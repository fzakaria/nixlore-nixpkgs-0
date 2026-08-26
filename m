From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus: Add glycin-loaders to wrapper XDG_DATA_DIRS
Date: Wed, 26 Aug 2026 01:49:45 +0000
Message-ID: <555938.c5419480733@nixpkgs.nixlore.dev>
In-Reply-To: <555938@nixpkgs.nixlore.dev>
References: <555938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555938#issuecomment-5419480733
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Consider simply adding `glycin-loaders` to `buildInputs` instead. That should already be sufficient because then [libglycin's setup hook](https://nixos.org/manual/nixpkgs/unstable/#libglycin-hooks) can automatically handle prefixing `XDG_DATA_DIRS` with `${glycin-loaders}/share`.

Tested this and worked on my side, I've updated the PR.
