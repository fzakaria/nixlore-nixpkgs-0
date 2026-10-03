From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-26.05] sunshine: 2026.516.143833 -> 2026.914.233613
Date: Sat, 03 Oct 2026 21:26:34 +0000
Message-ID: <566972.c5973646765@nixpkgs.nixlore.dev>
In-Reply-To: <566972@nixpkgs.nixlore.dev>
References: <566972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566972#issuecomment-5973646765
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Just pointing out that this backport is the security fix for [GHSA-fp6g-27w5-489j](https://github.com/LizardByte/Sunshine/security/advisories/GHSA-fp6g-27w5-489j).
> > > Happy to help test or sort out the Darwin and coredump bits if that gets it moving.
> > 
> > 
> > That would be very appreciated! I tested the darwin PR and it seems to be working, so we're just waiting on it getting merged. I have no clue about the coredump though
> 
> I also tried the coredump on a 26.05 box with capSysAdmin. The new Sunshine came up and the tray started. I never got the hang or the core dump…
> 
> I would not hold the security fix for that. If @knightpp still hits it, a coredumpctl info backtrace is what we need. Otherwise this can come out of draft. The commit-check note on the Darwin commit should clear once that commit is the one that landed on master, or a committer can dismiss it the same way @SuperSandro did last time.

This should be ready to merge
