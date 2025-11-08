From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] aliases: clean up
Date: Sat, 08 Nov 2025 11:18:56 +0000
Message-ID: <456065.c3506457864@nixpkgs.nixlore.dev>
In-Reply-To: <456065@nixpkgs.nixlore.dev>
References: <456065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456065#issuecomment-3506457864
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Whyyy??? Who does this help?

Cleaning up old cruft helps simplify the codebase. The alternative is to keep aliases forever, which _usually_ isn't what we want.

---

That said, I came here because several aliases I was using went straight from silent aliases to throws. I expected an intermediate stage, where aliases would warn (or warnOnInstantiate) for a release (or so) before eventually switching to throw. \
E.g. `firefox-wayland`, `noto-fonts-extra`, etc

Am I wrong to assume that deprecated aliases should usually warn for a while before they start throwing?

Am I wrong to assume that aliases that don't warn[^1] are implicitly _not_ deprecated (yet)?

[^1]: Or a warning conditional on `oldestSupportedReleaseIsAtLeast`.
