From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmnl: add dev output
Date: Wed, 21 Jan 2026 14:10:32 +0000
Message-ID: <482263.c3778330553@nixpkgs.nixlore.dev>
In-Reply-To: <482263@nixpkgs.nixlore.dev>
References: <482263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482263#issuecomment-3778330553
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick approval :)

> lib is only used in `buildInputs`/`nativeBuildInputs` where this shouldn't cause any breakage.

Small correction: I iterated all of `git grep 'libmnl$'` and found it only in `buildInputs` of expressions.
