From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angle: init at 7258
Date: Tue, 29 Jul 2025 15:42:04 +0000
Message-ID: <429389.rc2240255815@nixpkgs.nixlore.dev>
In-Reply-To: <429389.patch.e77bf38e5f9e@nixpkgs.nixlore.dev>
References: <429389@nixpkgs.nixlore.dev> <429389.patch.e77bf38e5f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429389#discussion_r2240255815
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angle/package.nix b/pkgs/by-name/an/angle/package.nix
> @@ -0,0 +1,146 @@
> [...]
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "angle";
> +  version = "7258";
> +
> +  gclientDeps = gclient2nix.importGclientDeps ./info.json;
> +  sourceRoot = "src";
> +

strictDeps = true;
