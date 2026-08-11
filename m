From: "staslyakhov" <staslyakhov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: chipsec
Date: Tue, 11 Aug 2026 17:44:54 +0000
Message-ID: <550494.c5256770248@nixpkgs.nixlore.dev>
In-Reply-To: <550494@nixpkgs.nixlore.dev>
References: <550494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550494#issuecomment-5256770248
X-GitHub-Login: staslyakhov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems as though it's the same issue that was fixed in chipsec2 with this commit: https://github.com/chipsec/chipsec/commit/77d4faa0423dcb70bb9e529225bd5b042c0ccbd4 .

I'll try to see if the chipsec maintainers are willing to also cherry pick it for chipsec1. If not, we might have to drop chipsec1 entirely.
