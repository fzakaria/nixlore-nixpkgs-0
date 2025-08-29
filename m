From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell{,Packages}: use recurseIntoAttrs
Date: Fri, 29 Aug 2025 06:56:00 +0000
Message-ID: <437195.c3235943860@nixpkgs.nixlore.dev>
In-Reply-To: <437195@nixpkgs.nixlore.dev>
References: <437195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437195#issuecomment-3235943860
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > it will show up on both.
> 
> Hydra may no longer need it due to a quirk of `nix-eval-jobs`: [NixOS/hydra@d84ff32#r162272621](https://github.com/NixOS/hydra/commit/d84ff32ce600204c6473889a3ff16cd6053533c9#r162272621).

Would still be needed with that change as as we do some filtering before it reaches hydra.
https://github.com/NixOS/nixpkgs/blob/89dcabecbfe84e911ae67dd11ca0ddb9662182ce/pkgs/top-level/release-lib.nix#L208-L219
