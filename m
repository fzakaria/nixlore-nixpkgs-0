From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.pypdfium2: skip test that does not work on ZFS
Date: Sun, 23 Aug 2026 20:20:27 +0000
Message-ID: <555821.c5388257204@nixpkgs.nixlore.dev>
In-Reply-To: <555821@nixpkgs.nixlore.dev>
References: <555821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555821#issuecomment-5388257204
X-GitHub-Login: mara004
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should this be skipped linux only? Darwin file systems don't force this, I believe.

FWIW the test case itself currently has a skipif `not sys.platform.startswith("linux")`
May be that it could be enabled on macOS; I don't recall if I had tried that or not.
