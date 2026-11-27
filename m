From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: 0-unstable-2026-11-17 -> 0-unstable-2026-11-24
Date: Fri, 27 Nov 2026 15:02:56 +0000
Message-ID: <593602.c7221557716@nixpkgs.nixlore.dev>
In-Reply-To: <593602@nixpkgs.nixlore.dev>
References: <593602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593602#issuecomment-7221557716
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@GaetanLepage](https://github.com/GaetanLepage) There is one small thing I noticed, which is that this doesn't yet have the `enableDefaultPath = false` on the systemd units that upstream hydra now has. That was supposed to go with this no-more-`PATH` stuff.
> 
> Can we do that in either this PR or a follow-up?

Good catch! Done.
