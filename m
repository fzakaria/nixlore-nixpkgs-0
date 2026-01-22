From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop{,-bin}: 7.85.0 -> 7.86.0
Date: Thu, 22 Jan 2026 15:36:16 +0000
Message-ID: <482653.rc2717434493@nixpkgs.nixlore.dev>
In-Reply-To: <482653.rc2717406802@nixpkgs.nixlore.dev>
References: <482653@nixpkgs.nixlore.dev> <482653.rc2717406802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482653#discussion_r2717434493
X-GitHub-Login: eclairevoyant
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

I merely ran the update script, no hashes were manually touched in the non-bin version.

(Unfortunately the -bin version needed manual intervention due to some copr api quirks where an older version got picked.)
