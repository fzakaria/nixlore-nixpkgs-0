From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxi: 1.8.2 -> 1.8.3
Date: Thu, 11 Jun 2026 02:58:21 +0000
Message-ID: <521707.r4473324499@nixpkgs.nixlore.dev>
In-Reply-To: <521707@nixpkgs.nixlore.dev>
References: <521707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521707#pullrequestreview-4473324499
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff: https://gitlab.freedesktop.org/xorg/lib/libxi/-/compare/libXi-1.8.2...libXi-1.8.3

changelog and diffs seem fine. built libxi on {x86_64,aarch64}-linux and a few assorted revdeps too.

marking for backport since this looks harmless and operating on uninitialized memory could be a security concern.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
