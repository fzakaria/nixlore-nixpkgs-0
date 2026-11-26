From: "ThePhoenix44" <ThePhoenix44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mullvad-vpn: 2026.5 -> 2026.6
Date: Thu, 26 Nov 2026 11:47:29 +0000
Message-ID: <588603.rc4707919990@nixpkgs.nixlore.dev>
In-Reply-To: <588603.rc4654656901@nixpkgs.nixlore.dev>
References: <588603@nixpkgs.nixlore.dev> <588603.rc4654656901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588603#discussion_r4707919990
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mullvad/package.nix b/pkgs/by-name/mu/mullvad/package.nix
> @@ -27,7 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      repo = "mullvadvpn-app";
>      tag = finalAttrs.version;
>      fetchSubmodules = true;
> -    hash = "sha256-ZhXOzoAPIftwvdMskwC0kbwfjPTK3b+0pP9ZI/rNn4E=";
> +    hash = "sha256-bnyzuYfD4G55BSVGbNYI6NrJK24L2t2pG6p7nLqfonc=";
>    };
>  
>    cargoHash = "sha256-qOBCfswWGwP7pWvd0ZAKTX7kYSJTMeJ5z1jHYjHyWZs=";

Cargo.lock is the same at both tags from what I can see, so its not a stale hash - builds and runs fine for me
