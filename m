From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mlterm: fix darwin build
Date: Sun, 25 Jan 2026 15:59:02 +0000
Message-ID: <483664.c3796866962@nixpkgs.nixlore.dev>
In-Reply-To: <483664@nixpkgs.nixlore.dev>
References: <483664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483664#issuecomment-3796866962
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error: some substitutes for the outputs of derivation '/nix/store/5a8m72cgjrhgsa2bgmz6rzx1q17y6r2a-source.drv' failed (usually happens due to networking issues); try '--fallback' to build derivation from source
error: Cannot build '/nix/store/85kq6g9zx7w7a859pbaliyl41rysn3v9-mlterm-3.9.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lf33nfx925l4jcbjvagaj1c18iwh00j8-mlterm-3.9.4
error: Build failed due to failed dependency
error: Cannot build '/nix/store/d2fgz21ps8badi7phyc2byhhzsdqvah2-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bhfmvha9xvqirkz1a0fyay8r3w8vv2l2-review-shell
┏━ 4 Errors: 
┃ error: Cannot build '/nix/store/d2fgz21ps8badi7phyc2byhhzsdqvah2-review-shell.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/bhfmvha9xvqirkz1a0fyay8r3w8vv2l2-review-shell
┃ error: Build failed due to failed dependency
┃ error: Cannot build '/nix/store/85kq6g9zx7w7a859pbaliyl41rysn3v9-mlterm-3.9.4.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/lf33nfx925l4jcbjvagaj1c18iwh00j8-mlterm-3.9.4
┃ error: some substitutes for the outputs of derivation '/nix/store/5a8m72cgjrhgsa2bgmz6rzx1q17y6r2a-source.drv' failed (usually happens due to ne…
