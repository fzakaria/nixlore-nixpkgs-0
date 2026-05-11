From: "jonathanlking" <jonathanlking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpq: support dontDisableStatic
Date: Mon, 11 May 2026 16:56:21 +0000
Message-ID: <519070.c4422898598@nixpkgs.nixlore.dev>
In-Reply-To: <519070@nixpkgs.nixlore.dev>
References: <519070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519070#issuecomment-4422898598
X-GitHub-Login: jonathanlking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, the motivation here is to use `libpq` with [static-haskell-nix](https://github.com/nh2/static-haskell-nix) to statically link Haskell binaries that consume `postgresql-libpq` (and downstream packages like `postgresql-simple`).
