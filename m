From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: use ld.bfd instead of gold
Date: Sun, 06 Dec 2026 11:13:05 +0000
Message-ID: <595942.c7456433192@nixpkgs.nixlore.dev>
In-Reply-To: <595942@nixpkgs.nixlore.dev>
References: <595942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595942#issuecomment-7456433192
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can rip out the support in this PR.

I would prefer that, since it makes reviewing a lot simpler and we can figure out how to do LLD support properly without blocking the `ld.gold` removal (too much).
