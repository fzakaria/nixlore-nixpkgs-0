From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Reapply "stdenv: Add CPE fields to meta"
Date: Sat, 08 Nov 2025 16:06:38 +0000
Message-ID: <439074.c3506675929@nixpkgs.nixlore.dev>
In-Reply-To: <439074@nixpkgs.nixlore.dev>
References: <439074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439074#issuecomment-3506675929
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is odd…

It’s off by default: https://github.com/NixOS/nixpkgs/blob/6916ec84aa21f2ed714ff262fc2b23348803585f/pkgs/top-level/config.nix#L283-L289

but it looks like it is enabled for the CI eval: https://github.com/NixOS/nixpkgs/blob/6916ec84aa21f2ed714ff262fc2b23348803585f/ci/eval/outpaths.nix#L34
