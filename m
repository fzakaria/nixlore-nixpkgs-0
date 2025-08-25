From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn: init at 2.8.2
Date: Mon, 25 Aug 2025 21:31:29 +0000
Message-ID: <429821.r3152646022@nixpkgs.nixlore.dev>
In-Reply-To: <429821@nixpkgs.nixlore.dev>
References: <429821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429821#pullrequestreview-3152646022
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Take a look at https://github.com/ConnorBaker/cuda-packages/blob/main/pkgs/development/python-modules/flash-attn/default.nix; it’s using a slightly different setup for CUDA (for example, I’ve packaged CUTLASS there) but it might help clean up the derivation.
