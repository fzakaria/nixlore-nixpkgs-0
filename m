From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Thu, 15 Oct 2026 21:20:27 +0000
Message-ID: <569770.rc4288398958@nixpkgs.nixlore.dev>
In-Reply-To: <569770.patch.7d2433b44fed@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.patch.7d2433b44fed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4288398958
X-GitHub-Login: MattSturgeon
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

Again, a comment removed even though the code it's commenting on hasn't changed. Was that intended?
