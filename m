From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: add nushell-integration test
Date: Tue, 14 Apr 2026 16:35:14 +0000
Message-ID: <500432.c4245573351@nixpkgs.nixlore.dev>
In-Reply-To: <500432@nixpkgs.nixlore.dev>
References: <500432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500432#issuecomment-4245573351
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wouldn't it be better to add these tests upstream atuin intead of nixpkgs ?

Possibly.
But I doubt the atuin maintainers would want all contributers to have to have nushell installed in order to be able to run cargo tests. So it would probably have to go in their nix flake checks. And in that case we wouldn't catch incompatibilities when bumping nushell here.

> Also this is just sourcing the file, it can catch syntax errors, but wouldn't catch functional issues such as [atuinsh/atuin#3308](https://github.com/atuinsh/atuin/issues/3308)

This is not intended to be a complete test suite, just minimal effort to catch breakage (similar to how Neovim plugins in nixpkgs have a `require` check hook that does not catch functional issues either).
