From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: bump default version to latest stable release 31.1
Date: Tue, 25 Aug 2026 06:11:40 +0000
Message-ID: <556299.c5406301907@nixpkgs.nixlore.dev>
In-Reply-To: <556299@nixpkgs.nixlore.dev>
References: <556299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556299#issuecomment-5406301907
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This nixpkgs-review [report](https://github.com/NixOS/nixpkgs/pull/556299#issuecomment-5405993119) looks weird:
> 
> * It basically says all packages depending on `pkgs.emacs` fail to build.
> * x86_64-linux finishes before aarch64-linux.
> 
> So I checked your nixpkgs-review log and find that those build failure are caused by the [failure of fetching](https://github.com/panchoh/niriga/actions/runs/32813164919/job/97696315105#step:5:5020) `pkgs.emacs.src`. Re-run nixpkgs-review multiple times should "fix" that.

Makes sense. Yesterday I had to jump through some hoops to get around savannha’s availability issues…
