From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundcraft: 0.12.1 -> 0.18.0
Date: Sun, 08 Nov 2026 11:04:20 +0000
Message-ID: <579358.rc4505977250@nixpkgs.nixlore.dev>
In-Reply-To: <579358.patch.4fa9202682e4@nixpkgs.nixlore.dev>
References: <579358@nixpkgs.nixlore.dev> <579358.patch.4fa9202682e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579358#discussion_r4505977250
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soundcraft/package.nix b/pkgs/by-name/so/soundcraft/package.nix
> @@ -154,6 +120,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      maintainers = with lib.maintainers; [
>        gaelj
>      ];
> -    platforms = rustc.meta.platforms;

Shouldn't this be kept ?
