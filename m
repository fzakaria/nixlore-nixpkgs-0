From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: 9.8 -> 9.9
Date: Wed, 21 Jan 2026 22:01:12 +0000
Message-ID: <460517.c3781358583@nixpkgs.nixlore.dev>
In-Reply-To: <460517@nixpkgs.nixlore.dev>
References: <460517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460517#issuecomment-3781358583
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's expectable but is in fact a behavior change (mirroring one upstream). See also #478594 (in which I fix .passthru.binlore, which this broke) and [this whole thread](https://lists.gnu.org/archive/html/coreutils/2026-01/msg00054.html) <small>(in which I embarrass myself)</small>

We should be able to use --with-selinux to create these binaries in the next coreutils release, as the patches Padraig sent should be present in the version of gnulib that the new release will use.
