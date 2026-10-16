From: "shamil2" <shamil2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Fri, 16 Oct 2026 17:11:21 +0000
Message-ID: <569770.rc4297258147@nixpkgs.nixlore.dev>
In-Reply-To: <569770.rc4288398958@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.rc4288398958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4297258147
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -86,9 +90,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>  
>    preBuild = lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
>      # Patch electron-builder to skip code signing on macOS.
> -    # The nix sandbox on public Darwin builders cannot spawn
> -    # `security find-identity` — trying gives spawn EPERM.

Unintentionally dropped as well. Restored.
