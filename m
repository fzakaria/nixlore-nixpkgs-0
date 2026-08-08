From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] libgsf: 1.14.55 -> 1.14.58
Date: Sat, 08 Aug 2026 22:06:17 +0000
Message-ID: <548392.r4889903898@nixpkgs.nixlore.dev>
In-Reply-To: <548392@nixpkgs.nixlore.dev>
References: <548392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548392#pullrequestreview-4889903898
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Verified that the package builds on `x86_64-linux`
- Verified basic functionality of the `gsf` binary. I can't really get the other binaries to work (I probably simply don't have suitable input files), but neither do I on `release-26-05`, so probably not a regression.
- Verified that a bunch of reverse dependencies build (e.g. gnumeric). No full nixpkgs-review run because I'd rather not build libreoffice.

Reviewed-by: thunze <thunze@users.noreply.github.com>
