From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.ghcup: deprecate
Date: Tue, 20 Jan 2026 09:55:57 +0000
Message-ID: <481229.c3771992034@nixpkgs.nixlore.dev>
In-Reply-To: <481229@nixpkgs.nixlore.dev>
References: <481229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481229#issuecomment-3771992034
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually think replacing `ghcup` with a `throw = "ghcup cannot be used to install the haskell tool chain on NixOS because there is no compatible bindist. Please install ghc etc. via Nix. On non-NixOS systems you can use the ghcup shell installer"`.

Could be a way forward. But I am not sure, I am open to other opinions as well.
