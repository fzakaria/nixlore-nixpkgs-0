From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mullvad-vpn: 2026.5 -> 2026.6
Date: Sat, 21 Nov 2026 19:47:59 +0000
Message-ID: <588603.rc4654656901@nixpkgs.nixlore.dev>
In-Reply-To: <588603.patch.fff0cbd3bf33@nixpkgs.nixlore.dev>
References: <588603@nixpkgs.nixlore.dev> <588603.patch.fff0cbd3bf33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588603#discussion_r4654656901
X-GitHub-Login: SigmaSquadron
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

I assumed this hash would also need updating?
