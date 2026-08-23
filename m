From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.pypdfium2: skip test that does not work on ZFS
Date: Sun, 23 Aug 2026 19:52:57 +0000
Message-ID: <555821.c5388131734@nixpkgs.nixlore.dev>
In-Reply-To: <555821@nixpkgs.nixlore.dev>
References: <555821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555821#issuecomment-5388131734
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(For those wondering like me, this is apparently happening when ZFS has [utf8only](https://openzfs.github.io/openzfs-docs/man/master/7/zfsprops.7.html#utf8only) which fails to create garbled names.)
