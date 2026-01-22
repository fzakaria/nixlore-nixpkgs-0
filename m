From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop{,-bin}: 7.85.0 -> 7.86.0
Date: Thu, 22 Jan 2026 21:37:35 +0000
Message-ID: <482653.rc2718728554@nixpkgs.nixlore.dev>
In-Reply-To: <482653.rc2717406802@nixpkgs.nixlore.dev>
References: <482653@nixpkgs.nixlore.dev> <482653.rc2717406802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482653#discussion_r2718728554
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

I did start to build `signal-desktop` and I didn't see it fail after a couple of hours, I didn't have the time to let it finish at that specific moment. Hash errors would usually show up earlier since the main drv would depend on it. Calling my PR a "waste of reviewers' time" is a bit rude.

After the surprising hash change was pointed out, I `callPackage`-d that file directly to verify the correct hashes - but honest mistakes deserve a bit more grace imo (especially since it's ‌e script itself that broke said hash)
