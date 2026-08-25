From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: bump default version to latest stable release 31.1
Date: Tue, 25 Aug 2026 06:05:23 +0000
Message-ID: <556299.c5406248736@nixpkgs.nixlore.dev>
In-Reply-To: <556299@nixpkgs.nixlore.dev>
References: <556299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556299#issuecomment-5406248736
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This nixpkgs-review [report][1] looks weird:

- It basically says all packages depending on `pkgs.emacs` fail to build.
- x86_64-linux finishes before aarch64-linux.

So I checked your nixpkgs-review log and find that those build failure are caused by the [failure of fetching][2] `pkgs.emacs.src`.  Re-run nixpkgs-review multiple times should "fix" that.

[1]: https://github.com/NixOS/nixpkgs/pull/556299#issuecomment-5405993119
[2]: https://github.com/panchoh/niriga/actions/runs/32813164919/job/97696315105#step:5:5020
