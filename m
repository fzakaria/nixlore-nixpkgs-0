From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.stan: fix build
Date: Sat, 06 Jun 2026 23:08:23 +0000
Message-ID: <528896.rc3368420402@nixpkgs.nixlore.dev>
In-Reply-To: <528896.rc3368345094@nixpkgs.nixlore.dev>
References: <528896@nixpkgs.nixlore.dev> <528896.rc3368345094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528896#discussion_r3368420402
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -168,6 +168,7 @@ with haskellLib;
>            null;
>      }
>    );
> +  extensions_0_1_1_0 = doJailbreak super.extensions_0_1_1_0;

Hmm, well, I floated it up from `hls_overlay` below.
That said, it's just been fixed on hackage: https://github.com/kowainik/extensions/pull/120
