From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel: support empty-string values via `lib.kernel.freeform ""`
Date: Tue, 09 Jun 2026 10:12:10 +0000
Message-ID: <517382.c4658719734@nixpkgs.nixlore.dev>
In-Reply-To: <517382@nixpkgs.nixlore.dev>
References: <517382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517382#issuecomment-4658719734
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait I was wrong, the "simpler" substitution of `$buildRoot/.config` and/or `$buildRoot/include/config/auto.conf` is not working - my previous comment was false. You still were right as for the `mkConfig` diff in `pkgs/libux-rpi/package.nix`. I fully built the kernel with it.

I can only testify this works, but it'd be nice to get @alyssais' final approval on this PR - it should be fully ready now.
