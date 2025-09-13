From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpris-discord-rpc: rename to music-discord-rpc
Date: Sat, 13 Sep 2025 17:53:17 +0000
Message-ID: <442666.rc2346872613@nixpkgs.nixlore.dev>
In-Reply-To: <442666.patch.d7365a3e3544@nixpkgs.nixlore.dev>
References: <442666@nixpkgs.nixlore.dev> <442666.patch.d7365a3e3544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442666#discussion_r2346872613
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-discord-rpc/package.nix b/pkgs/by-name/mu/music-discord-rpc/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  dbus,
> +  openssl,
> +  stdenv,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "music-discord-rpc";
> +  version = "0.6.1";

I suggest not renaming and update in the same commit, instead in two commits, first is the rename of the same version 0.5.1, second one an update to 0.6.1.
