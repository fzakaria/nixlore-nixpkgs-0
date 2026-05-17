From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macaulay2: add darwin support
Date: Sun, 17 May 2026 00:30:12 +0000
Message-ID: <519802.c4468640718@nixpkgs.nixlore.dev>
In-Reply-To: <519802@nixpkgs.nixlore.dev>
References: <519802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519802#issuecomment-4468640718
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also having `check(261, "Core")` failing on my machine, though...

@wegank does `GC_PRINT_STATS=1 M2 --check 2` say anything useful around check_261?  The only thing that I can think of is something in that realm (no idea what about Darwin would trigger it).  There were some similar issues for old 32-bit Debian builds a while ago.
