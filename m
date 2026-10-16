From: "zraexy" <zraexy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] orca-slicer: drop gcc-unwrapped
Date: Fri, 16 Oct 2026 19:10:13 +0000
Message-ID: <574908.c6222808634@nixpkgs.nixlore.dev>
In-Reply-To: <574908@nixpkgs.nixlore.dev>
References: <574908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574908#issuecomment-6222808634
X-GitHub-Login: zraexy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can reproduce the startup crash on nixpkgs-unstable, but not nixos-26.05. Are we sure this needs/should be backported?

Honestly, I'm not sure.
@PrismKitty [indicated](https://github.com/NixOS/nixpkgs/pull/557126#issuecomment-6219158020) that a backport is necessary. However, I run unstable, and have not had time to check for the bug in 26.05.
I'm happy to close, if this is truly not necessary.
