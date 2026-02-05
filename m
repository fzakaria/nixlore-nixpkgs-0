From: "samemrecebi" <samemrecebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citron-emu: init at version 0.12.25
Date: Thu, 05 Feb 2026 18:11:59 +0000
Message-ID: <482846.rc2770485313@nixpkgs.nixlore.dev>
In-Reply-To: <482846.rc2751982373@nixpkgs.nixlore.dev>
References: <482846@nixpkgs.nixlore.dev> <482846.rc2751982373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482846#discussion_r2770485313
X-GitHub-Login: samemrecebi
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

fixed and tested
