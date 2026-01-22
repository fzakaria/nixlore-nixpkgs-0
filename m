From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop{,-bin}: 7.85.0 -> 7.86.0
Date: Thu, 22 Jan 2026 18:05:03 +0000
Message-ID: <482653.rc2718028869@nixpkgs.nixlore.dev>
In-Reply-To: <482653.rc2717406802@nixpkgs.nixlore.dev>
References: <482653@nixpkgs.nixlore.dev> <482653.rc2717406802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482653#discussion_r2718028869
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/libsignal-node.nix b/pkgs/by-name/si/signal-desktop/libsignal-node.nix
> @@ -33,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      hash = "sha256-WQdaE9RqRn0/DldUC8FgLALagVGit0Cd3n90t0nEgUs=";
>    };
>  
> -  cargoHash = "sha256-2vIEBQmMBLppk4/t8mvR1n2K/YWUtUaxNl9SpUCNVM8=";
> +  cargoHash = "sha256-AzH1rZFqEH8sovZZfJykvsEmCedEZWigQFHWHl6/PdE=";

This was a temporary hash from the updater:
https://github.com/NixOS/nixpkgs/blob/380c90c65040a874b597505ca2248337c29a6002/pkgs/common-updater/scripts/update-source-version#L200

which means it was probably interrupted by network error or something. Please try building the derivation before opening PR with an update, otherwise it's a waste of reviewers' time and it's better to wait for nixpkgs-update-bot.
