From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: remove myself as maintainer from reflex-frp and obsidian packages
Date: Thu, 08 Jan 2026 18:30:47 +0000
Message-ID: <477850.c3725131077@nixpkgs.nixlore.dev>
In-Reply-To: <477850@nixpkgs.nixlore.dev>
References: <477850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477850#issuecomment-3725131077
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  The script probably errored, when trying to call treefmt instead of succeeding.

Confirmed, running it again and looking more carefully I see
```./maintainers/scripts/haskell/regenerate-hackage-packages.sh: line 105: nixfmt: command not found```


> You probably didn't run the script from within a nix-shell, where treefmt was available. 

Hmm then should it be present in the shebang?

https://github.com/NixOS/nixpkgs/blob/a17613f0c35a2dcb8942a36b8f0710d712d62662/maintainers/scripts/haskell/regenerate-hackage-packages.sh#L1-L2
