From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffutils: disable getopt-gnu/posix tests on gnu -> musl cross
Date: Sun, 12 Oct 2025 18:56:45 +0000
Message-ID: <451147.r3329359672@nixpkgs.nixlore.dev>
In-Reply-To: <451147@nixpkgs.nixlore.dev>
References: <451147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451147#pullrequestreview-3329359672
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-build -A pkgsCross.musl64.diffutils` works now, from a stock x86_64 gnu/glibc builder.

Reviewed-by: uninsane <uninsane@users.noreply.github.com>
