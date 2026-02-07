From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniux: 0.7.0 -> 0.8.1
Date: Sat, 07 Feb 2026 16:56:54 +0000
Message-ID: <486714.c3864829677@nixpkgs.nixlore.dev>
In-Reply-To: <486714@nixpkgs.nixlore.dev>
References: <486714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486714#issuecomment-3864829677
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://gitlab.torproject.org/tpo/core/oniux/-/commit/80a3dd882c22151c861c6f8c7f05750f472926e1 the behaviour for namespace availability checking changed.

> Previously, it only checked for `1`, not handling the missing file case.

The new behaviour does not work on my machine, becuase I don't have `/proc/sys/kernel/unprivileged_userns_clone`.

I think this maybe a debian/ubuntu kernel feature?
https://salsa.debian.org/kernel-team/linux/-/blob/debian/latest/debian/patches/debian/add-sysctl-to-disallow-unprivileged-CLONE_NEWUSER-by-default.patch
