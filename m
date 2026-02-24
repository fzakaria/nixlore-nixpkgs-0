From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: opus-tools
Date: Tue, 24 Feb 2026 16:15:35 +0000
Message-ID: <493680.c3953219454@nixpkgs.nixlore.dev>
In-Reply-To: <493680@nixpkgs.nixlore.dev>
References: <493680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493680#issuecomment-3953219454
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clarification from the opus team,

> That is a failure building libopusenc (a dependency of opus-tools). libopusenc 0.3 was released to fix this. If you update to libopusenc 0.3 it should work with opus 1.6.1 and opus-tools 0.2.

https://github.com/xiph/opus-tools/issues/105#issuecomment-3953063439


Indeed, we should go for a forward fix of just updating things.
