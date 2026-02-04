From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citron-emu: init at version 0.12.25
Date: Wed, 04 Feb 2026 17:09:04 +0000
Message-ID: <482846.rc2765066229@nixpkgs.nixlore.dev>
In-Reply-To: <482846.rc2751982373@nixpkgs.nixlore.dev>
References: <482846@nixpkgs.nixlore.dev> <482846.rc2751982373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482846#discussion_r2765066229
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/citron-emu/package.nix b/pkgs/by-name/ci/citron-emu/package.nix
> @@ -0,0 +1,207 @@
> [...]
> +    qttools
> +    qtwayland
> +    qtwebengine
> +    wrapQtAppsHook
> +    ;
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  inherit nx_tzdb;

The `preConfigure` hook uses the variable defined in the `let` block above. This line injects it into environment of the derivation.
