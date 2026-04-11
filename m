From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-watcom-v2-unwrapped: 0-unstable-2025-11-15 -> 0-unstable-2026-04-11, disable strictflexarrays1 to fix build
Date: Sat, 11 Apr 2026 22:00:57 +0000
Message-ID: <509090.c4230253827@nixpkgs.nixlore.dev>
In-Reply-To: <509090@nixpkgs.nixlore.dev>
References: <509090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509090#issuecomment-4230253827
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The Open Watcom compiler has a buffer overflow

Please show the error, report upstream if it isn't already, and add a reference to the upstream issue in the code. Fixing the issue instead of disabling a security option would also be preferred…

> at runtime when compiling

So is it at compile-time, when OW is being built? Or at run-time, when OW is already built and being used to compile smth else?
