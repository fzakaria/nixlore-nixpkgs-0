From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shiru: init at 6.6.0
Date: Sat, 09 May 2026 21:25:53 +0000
Message-ID: <467929.rc3213912912@nixpkgs.nixlore.dev>
In-Reply-To: <467929.patch.81d43b573e26@nixpkgs.nixlore.dev>
References: <467929@nixpkgs.nixlore.dev> <467929.patch.81d43b573e26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467929#discussion_r3213912912
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shiru/package.nix b/pkgs/by-name/sh/shiru/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +  ];
> +
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit (finalAttrs) pname version src;
> +    prePnpmInstall = ''
> +      cd electron
> +    '';
> +    fetcherVersion = 2;

there appear to be [a effort](https://github.com/NixOS/nixpkgs/pull/514075) to move to `fetcherVersion = 3`.
