From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian-headless: init at 0.0.14
Date: Thu, 02 Jul 2026 14:54:52 +0000
Message-ID: <537074.rc3514025043@nixpkgs.nixlore.dev>
In-Reply-To: <537074.rc3512996022@nixpkgs.nixlore.dev>
References: <537074@nixpkgs.nixlore.dev> <537074.rc3512996022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537074#discussion_r3514025043
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obsidian-headless/package.nix b/pkgs/by-name/ob/obsidian-headless/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit (finalAttrs)
> +      pname
> +      version
> +      src
> +      ;
> +    inherit pnpm;
> +    fetcherVersion = 3;

done
