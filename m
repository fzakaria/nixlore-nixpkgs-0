From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 21:12:08 +0000
Message-ID: <591060.c7392431815@nixpkgs.nixlore.dev>
In-Reply-To: <591060@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#issuecomment-7392431815
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `aarch64-linux` and `aarch64-darwin` no rebuilds is suspicious

That's expected: this PR only sets `meta.platforms = [ "x86_64-linux" ]`, so there's nothing to build on the other systems.  aarch64-linux and riscv64-linux come in the stacked #595759.
