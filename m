From: "tomasz-feliksik" <tomasz-feliksik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openlogi: 0.3.4 -> 0.6.25, add Linux support
Date: Mon, 10 Aug 2026 19:25:01 +0000
Message-ID: <550846.rc3752678420@nixpkgs.nixlore.dev>
In-Reply-To: <550846.rc3749459299@nixpkgs.nixlore.dev>
References: <550846@nixpkgs.nixlore.dev> <550846.rc3749459299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550846#discussion_r3752678420
X-GitHub-Login: tomasz-feliksik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openlogi/package.nix b/pkgs/by-name/op/openlogi/package.nix
> @@ -59,21 +103,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -    done
> -
> -    mkdir -p crates/openlogi-gui/icon
> -    png2icns crates/openlogi-gui/icon/AppIcon.icns "$iconset"/*.png
> -
>      rm -rf crates/openlogi-gui/assets
>      mkdir -p crates/openlogi-gui/assets
>    '';

Good point - I've checked it and removed in the new update.
