From: "Sejder" <Sejder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: opencode
Date: Tue, 03 Nov 2026 13:12:13 +0000
Message-ID: <582673.c6604744824@nixpkgs.nixlore.dev>
In-Reply-To: <582673@nixpkgs.nixlore.dev>
References: <582673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582673#issuecomment-6604744824
X-GitHub-Login: Sejder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduced on x86_64-linux (Nix 2.34.9, bun 1.4.4) at f9887a8a434bfba06e20dfc77bc8e0628266af84:
  error: hash mismatch in fixed-output derivation '/nix/store/kfdz406fa44wmh8bgiq2d7nnbxa19f0f-opencode-node_modules-2.2.5.drv':
  specified: sha256-xfOVcw1+waLVNhFDwzOtzxrUSQEogvn88YomydOlhwc=
  got:    sha256-prx9dX7kUvs/E3zopkaPk5LXh3xJAy5sZeum/W8L7cA=
