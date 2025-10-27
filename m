From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: fix build with gcc15
Date: Mon, 27 Oct 2025 16:57:59 +0000
Message-ID: <447813.r3384549638@nixpkgs.nixlore.dev>
In-Reply-To: <447813@nixpkgs.nixlore.dev>
References: <447813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447813#pullrequestreview-3384549638
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested, but only

* after cherry-picking onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/6a08e6bb4e46ff7fcbb53d409b253f6bad8a28ce)
* on `x86_64-linux`
* with current default gcc
* with a couple of printer drivers / ppd files that use `cups-filters`
* not with real hardware, just printing "into a file".

When cups calls filters from `cups-filters`, they produce data without any error.  So while I can't report that the result is a correct and beautiful print job, the package still builds and the resulting binaries seem to work without errors.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
