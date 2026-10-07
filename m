From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 48.0.1 -> 49.0.2
Date: Wed, 07 Oct 2026 22:00:11 +0000
Message-ID: <567149.c6047703269@nixpkgs.nixlore.dev>
In-Reply-To: <567149@nixpkgs.nixlore.dev>
References: <567149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567149#issuecomment-6047703269
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it'd be nice to backport some form of this for all these GHSAs, but idk if there's a good way to do that with these major version upgrades.

We have `wasmtime_36`/LTS in nixos-unstable now, but not in 26.05; for 26.11 we could consider continously backporting the main version releases @ereslibre?
Also 48 is another LTS since August: https://docs.wasmtime.dev/stability-release.html#current-versions
and our one dependency for 36, treesitter, switched to 48 in v0.27.0: https://github.com/tree-sitter/tree-sitter/pull/5887
