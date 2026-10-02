From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python313: 3.13.15 -> 3.13.16; python314: 3.14.7 -> 3.14.8
Date: Fri, 02 Oct 2026 10:06:35 +0000
Message-ID: <569174.c5949947183@nixpkgs.nixlore.dev>
In-Reply-To: <569174@nixpkgs.nixlore.dev>
References: <569174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569174#issuecomment-5949947183
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There will be some fallout for backporting in 26.05 with the anyio library. We've currently opted for patching it:

https://github.com/Cyberus-Linux/nixpkgs/commit/54cd530edf9f13a50d14dc6b150c8ee3f9b1ec07

But @samueldr-at-cyberus also has the patches to backport a recent anyio version and fixup any fallout. We're happy to drive this.
