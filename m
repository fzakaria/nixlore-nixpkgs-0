From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: Fix cross
Date: Wed, 10 Dec 2025 13:22:04 +0000
Message-ID: <469584.c3637067700@nixpkgs.nixlore.dev>
In-Reply-To: <469584@nixpkgs.nixlore.dev>
References: <469584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469584#issuecomment-3637067700
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since I compiled quite a few cross-postgresql already as-is, what do I need to do to reproduce this?

Are you sure you don't have binfmt enabled?

`nix build ".#pkgsCross.aarch64-multiplatform.postgresql"` on `nixos-unstable`
