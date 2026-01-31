From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tauri: gstreamer plugin for asset protocol
Date: Sat, 31 Jan 2026 13:13:31 +0000
Message-ID: <483356.rc2749553064@nixpkgs.nixlore.dev>
In-Reply-To: <483356.rc2749312872@nixpkgs.nixlore.dev>
References: <483356@nixpkgs.nixlore.dev> <483356.rc2749312872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483356#discussion_r2749553064
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
> @@ -49,6 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    passthru = {
>      # See ./doc/hooks/tauri.section.md
>      hook = callPackage ./hook.nix { cargo-tauri = finalAttrs.finalPackage; };
> +    gst-plugin = callPackage ./gst-plugin.nix { };

Fix: https://github.com/NixOS/nixpkgs/pull/485618
