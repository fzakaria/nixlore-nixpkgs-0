From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] love_0_10: drop
Date: Tue, 30 Dec 2025 19:51:24 +0000
Message-ID: <447805.c3700322012@nixpkgs.nixlore.dev>
In-Reply-To: <447805@nixpkgs.nixlore.dev>
References: <447805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447805#issuecomment-3700322012
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Motivation?

Per documentation there must be a reason for keeping multiple versions:
https://github.com/NixOS/nixpkgs/blob/d0aab5bfa170dbf1a0dc1005ba1ce550065a1120/pkgs/README.md?plain=1#L479

> Love2D games are often published as frozen artifacts, and backward compatibility is within minor versions.

There are no more games depending on this version in nixpkgs. If you think it's likely that such games will be added or that it's useful for out of tree packages then I'm fine with closing this PR.
