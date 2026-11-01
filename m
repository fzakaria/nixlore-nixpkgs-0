From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] jellyfin-mpv-shim: 3.1.0 -> 3.3.0, python3Packages.python-mpv-jsonipc: 1.4.0 -> 1.5.0
Date: Sun, 01 Nov 2026 20:00:40 +0000
Message-ID: <581026.rc4437127251@nixpkgs.nixlore.dev>
In-Reply-To: <581026.rc4436976943@nixpkgs.nixlore.dev>
References: <581026@nixpkgs.nixlore.dev> <581026.rc4436976943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581026#discussion_r4437127251
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
> @@ -102,22 +87,24 @@ python3Packages.buildPythonApplication rec {
> [...]
> -      # shader-pack licenses (github:iwalton3/default-shader-pack)
> -      # KrigBilateral, SSimDownscaler, NNEDI3
> -      gpl3Plus
> -      # Anime4K, FSRCNNX
> -      mit
> -      # Static Grain
> -      unlicense
> +    changelog = "https://github.com/jellyfin/jellyfin-mpv-shim/releases/tag/v${finalAttrs.version}";

`src` comes from `fetchPypi` here, so there isn't a `tag` attribute to grab.
