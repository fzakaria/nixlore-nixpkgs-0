From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] linux-manual: make kernel-doc.py and split-man.pl executable so patchShebangs doesn't skip them
Date: Mon, 04 Aug 2025 05:13:18 +0000
Message-ID: <430657.r3082692863@nixpkgs.nixlore.dev>
In-Reply-To: <430657@nixpkgs.nixlore.dev>
References: <430657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430657#pullrequestreview-3082692863
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! This fixes the build of `pkgs.linuxPackages_latest` (Linux 6.16) for me.

> That is some nasty behaviour of patchShebangs. It may make sense to skip non‐executable files when recursively patching a directory tree, but perhaps less so for individual files explicitly provided on the command line.

+1 to this

Also, do we know if anyone has tried to upstream the executable bits on these scripts?

Reviewed-by: jfly <jfly@users.noreply.github.com>
