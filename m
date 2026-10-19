From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Mon, 19 Oct 2026 07:55:03 +0000
Message-ID: <569770.rc4311480826@nixpkgs.nixlore.dev>
In-Reply-To: <569770.patch.7d2433b44fed@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.patch.7d2433b44fed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4311480826
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -184,9 +193,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>      homepage = "https://opencode.ai";
> -    inherit (opencode.meta) changelog platforms;
> +    inherit (opencode.meta)
> +      changelog
> +      maintainers
> +      platforms
> +      ;
>      license = lib.licenses.mit;

Optional: license could also be inherited, since it's the same source/repo.
