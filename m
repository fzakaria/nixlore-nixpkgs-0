From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc{924,963,984}Binary: use `broken` for NCG check
Date: Sun, 07 Sep 2025 23:39:00 +0000
Message-ID: <441069.c3264153641@nixpkgs.nixlore.dev>
In-Reply-To: <441069@nixpkgs.nixlore.dev>
References: <441069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441069#issuecomment-3264153641
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wonder if it’d be good to have an advisory CI eval check for some platform that we don’t fully support but that you could reasonably expect to at least have working eval (e.g. one of i686, ARMv7, RISC‐V, LoongArch64).
