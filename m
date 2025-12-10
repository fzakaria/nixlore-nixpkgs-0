From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: reconfigure build system
Date: Wed, 10 Dec 2025 10:24:42 +0000
Message-ID: <469356.c3636381858@nixpkgs.nixlore.dev>
In-Reply-To: <469356@nixpkgs.nixlore.dev>
References: <469356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469356#issuecomment-3636381858
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's generally a risk of making stdenv bootstrapping longer, .i.e. increasing the time to build stdenv changes.  This PR in particular seems to only add two `autoconf-2.69` builds to the whole bootstrap process, if I look right at comparing `--dry-run` on x86_64-linux.  That seems fine.
