From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modular services tracking
Date: Fri, 15 May 2026 08:03:27 +0000
Message-ID: <428084.c4458103935@nixpkgs.nixlore.dev>
In-Reply-To: <428084@nixpkgs.nixlore.dev>
References: <428084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428084#issuecomment-4458103935
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Modular services is a within-Nixpkgs experiment. No externally written modular services are promised anything.
> 
> Which makes no sense because the only init system fleshed out in this repo is systemd. We have packages for `runit`, `finit`, `sysvinit`, ... and no way for those packages to actually consume said services - so any impl automatically gets shoved out-of-tree.

As work like “package modules” progresses—aiming to migrate non-service-specific options—we’ll eventually see NixOS modules built on top of these more modular abstractions. Once both “modular services” and “package modules” mature, eventually this pave the way for supporting or making it easier to support alternative init systems in NixOS down the line, right?
