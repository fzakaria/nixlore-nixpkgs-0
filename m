From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmeters: unstable-2025-12-15 -> 1.4.1
Date: Thu, 28 May 2026 00:15:01 +0000
Message-ID: <521029.rc3314589463@nixpkgs.nixlore.dev>
In-Reply-To: <521029.rc3314494456@nixpkgs.nixlore.dev>
References: <521029@nixpkgs.nixlore.dev> <521029.rc3314494456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521029#discussion_r3314589463
X-GitHub-Login: magnetophon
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

Thanks, done.
