From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb*: fix build for x86_64-darwin and musl
Date: Sat, 21 Feb 2026 15:11:04 +0000
Message-ID: <492716.c3938935657@nixpkgs.nixlore.dev>
In-Reply-To: <492716@nixpkgs.nixlore.dev>
References: <492716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492716#issuecomment-3938935657
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried the fix for `musl` and it does seem to fix the issue at hand, however, the package was already in broken for `pkgsMusl` before my refactoring so it doesn't completely fix the build (I encountered multiple errors so I gave up trying to quickly fix it).

Relevant for this PR: since it addressed the musl issue I expect it to fix darwin as well, which was the point.
