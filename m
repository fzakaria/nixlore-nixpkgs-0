From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbsd.makefs: fix build on Linux
Date: Wed, 11 Nov 2026 20:47:36 +0000
Message-ID: <586808.c6806736777@nixpkgs.nixlore.dev>
In-Reply-To: <586808@nixpkgs.nixlore.dev>
References: <586808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586808#issuecomment-6806736777
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is openbsd makefs an important bootstrapping tool such that it should be able to run on a Linux system, or should we mark it as `meta.platforms = lib.platforms.openbsd`?

I think it may be useful if you want to build filesystem images for OpenBSD ramdisks/VMs from a Linux host, but this is just a guess. 
It was added with platforms.all and compat.patch explicitly supports non-OpenBSD hosts, so I kept that and only fixed the regression from the header change.
