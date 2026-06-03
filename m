From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity-cli: clean up derivation and updateScript
Date: Wed, 03 Jun 2026 16:20:48 +0000
Message-ID: <527053.rc3350180247@nixpkgs.nixlore.dev>
In-Reply-To: <527053.rc3346079898@nixpkgs.nixlore.dev>
References: <527053@nixpkgs.nixlore.dev> <527053.rc3346079898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527053#discussion_r3350180247
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
> @@ -1,58 +1,53 @@
> [...]
>  
> -  src = source;
> -
>    strictDeps = true;
>    __structuredAttrs = true;
>  
> -  nativeBuildInputs = lib.optionals stdenv.isLinux [ autoPatchelfHook ];
> +  inherit src;

right, thanks.
