From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra: 12.0 -> 12.0.2
Date: Sat, 14 Feb 2026 13:24:59 +0000
Message-ID: <480772.c3901916601@nixpkgs.nixlore.dev>
In-Reply-To: <480772@nixpkgs.nixlore.dev>
References: <480772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480772#issuecomment-3901916601
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we backport this to 25.11?

I'm not entirely sure how far the "no incompatible changes" rule reaches, since the changelog for 12.0.2 has the following:

> Debugger:Emulator. (GP-6340) Removed PcodeTraceDataAccess.intersectUnknown in favor of intersectViewKnown with sutract.
