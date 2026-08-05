From: "SUBHAM-ROY" <SUBHAM-ROY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iptvnator: init at 0.22.0
Date: Wed, 05 Aug 2026 07:09:14 +0000
Message-ID: <540929.rc3718645068@nixpkgs.nixlore.dev>
In-Reply-To: <540929.rc3716425566@nixpkgs.nixlore.dev>
References: <540929@nixpkgs.nixlore.dev> <540929.rc3716425566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540929#discussion_r3718645068
X-GitHub-Login: SUBHAM-ROY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/iptvnator/package.nix b/pkgs/by-name/ip/iptvnator/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +  electron = electron_41;
> +in
> +buildNpmPackage {
> +  inherit pname version src;
> +
> +  npmConfigHook = pnpmConfigHook;
> +
> +  npmDeps = null;

Also followed the [feishin](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/fe/feishin/package.nix) package here and kept `buildNpmPackage`. Happy to switch to `stdenv.mkDerivation` with the `pnpm.*` hooks if you prefer.
