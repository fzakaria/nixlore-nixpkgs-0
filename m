From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: fix build on case-insensitive filesystems; add install check
Date: Wed, 24 Sep 2025 16:02:12 +0000
Message-ID: <445168.c3329669419@nixpkgs.nixlore.dev>
In-Reply-To: <445168@nixpkgs.nixlore.dev>
References: <445168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445168#issuecomment-3329669419
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I see it upstream too: https://git.dpkg.org/cgit/dpkg/dpkg.git/tree/scripts/t?h=1.22.21. So we would still want to report it upstream even if we fetch from this repository.

We could also switch to the tarball, if it avoids the problem by omits testing scripts? But I think generally fetching from repositories is nicer when we can.

I can check the build on case‐insensitive Darwin.
