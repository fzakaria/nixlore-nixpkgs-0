From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: use ld.bfd instead of gold
Date: Sun, 06 Dec 2026 11:08:15 +0000
Message-ID: <595942.c7456371982@nixpkgs.nixlore.dev>
In-Reply-To: <595942@nixpkgs.nixlore.dev>
References: <595942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595942#issuecomment-7456371982
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd prefer default to `ld.bfd` as a first, step and continuing to use `ld.gold` where necessary, i.e. ARM 32-bit. We can add support for LLD in the next step. [..] aarch32 support in GHC/Haskell is dubious at best, so we can probably even afford to break it on unstable

Works for me. Waiting for https://github.com/NixOS/nixpkgs/pull/416089 is a viable path for 32-bit arm.

I can rip out the support in this PR.
