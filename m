From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sc: (2024-08-15) fails to build on nixos-unstable (modern GCC/glibc)
Date: Sun, 22 Feb 2026 03:28:56 +0000
Message-ID: <492855.c3940054617@nixpkgs.nixlore.dev>
In-Reply-To: <492855@nixpkgs.nixlore.dev>
References: <492855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492855#issuecomment-3940054617
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

latest upstream seems to build, so it mainly just seems to be an issue of our version of `sc` being out of date. Just opened a version bump pr, which fixes this. Not sure the upstream issue is needed.
