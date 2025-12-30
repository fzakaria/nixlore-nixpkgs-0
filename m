From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] love_0_10: drop
Date: Tue, 30 Dec 2025 21:21:42 +0000
Message-ID: <447805.c3700592491@nixpkgs.nixlore.dev>
In-Reply-To: <447805@nixpkgs.nixlore.dev>
References: <447805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447805#issuecomment-3700592491
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Per documentation there must be a reason for keeping multiple versions:

This is a programming platform, except that unlike Node or something like that, its typical use is not exposed to external attacks.

> maintenance burden

Good software works for a long time without being touched, which is why I ask for specific problems with it.

> There are no more games depending on this version in nixpkgs. 

Wait, people package love2d games?? Like with Wine and classical Win32 games, if you have a known-good love2d version for the `.love` file, you just go and launch it, little point in packaging it.
