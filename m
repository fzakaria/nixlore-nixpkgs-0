From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: 1.10.3 -> 1.13.1
Date: Sat, 29 Nov 2025 10:16:32 +0000
Message-ID: <458076.rc2572938099@nixpkgs.nixlore.dev>
In-Reply-To: <458076.rc2519384647@nixpkgs.nixlore.dev>
References: <458076@nixpkgs.nixlore.dev> <458076.rc2519384647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458076#discussion_r2572938099
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
> @@ -25,30 +25,42 @@ let
> [...]
>      export * from "./${db false}";
>      EOF
> +
> +    # OSS-iffy
> +    echo "export const build = \"$BUILD\" as any;" > server/build.ts
> +    cp tsconfig.oss.json tsconfig.json
> +    rm -rf server/private
>    '';

huh, handy!
