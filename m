From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmeters: unstable-2025-12-15 -> 1.4.1
Date: Wed, 27 May 2026 23:41:45 +0000
Message-ID: <521029.rc3314494456@nixpkgs.nixlore.dev>
In-Reply-To: <521029.patch.41845b3c0d81@nixpkgs.nixlore.dev>
References: <521029@nixpkgs.nixlore.dev> <521029.patch.41845b3c0d81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521029#discussion_r3314494456
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmeters/package.nix b/pkgs/by-name/op/openmeters/package.nix
> @@ -50,14 +51,27 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +      with per-application and per-device capture.
> +    '';
> +
>      homepage = "https://github.com/httpsworldview/openmeters";
> -    license = lib.licenses.mit;
> +    changelog = "https://github.com/httpsworldview/openmeters/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Plus;
>      maintainers = [ lib.maintainers.bitbloxhub ];

Feel free to add yourself as a maintainer here if you want!
