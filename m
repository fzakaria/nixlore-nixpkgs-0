From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snes9x: patch CVE-2026-134856; libretro.snes9x: 0-unstable-2026-09-24 -> 0-unstable-2026-12-04
Date: Sat, 28 Nov 2026 06:04:41 +0000
Message-ID: <593317.c7235065251@nixpkgs.nixlore.dev>
In-Reply-To: <593317@nixpkgs.nixlore.dev>
References: <593317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593317#issuecomment-7235065251
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally I would prefer not to apply `knownVulnerabilities`, mostly because the vulnerability in question is irrelevant, and it would simply cause alert fatigue.
> 
> I simply don't see how it is a problem, like, what is the attack scenario here exactly? An emulator user gets a suspicious savestate from the internet, tries to load it, and the emulator crashes. This is out-of-bounds read, so the attacker cannot exactly do anything other than making emulator crash.
> 
> The crash doesn't cause any data loss, because, well, loading a savestate always erases whatever data was loaded previously loaded into SNES RAM, even when savestates don't try to crash the emulator.

True, I agree. That is why I'd prefer to wait it to be merged upstream or patch.
