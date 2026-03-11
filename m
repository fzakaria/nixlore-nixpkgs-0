From: "Xarianne" <Xarianne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_zen: 6.19.5 introduces severe AMD IOMMU boot regression
Date: Wed, 11 Mar 2026 16:46:04 +0000
Message-ID: <496329.c4040594735@nixpkgs.nixlore.dev>
In-Reply-To: <496329@nixpkgs.nixlore.dev>
References: <496329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496329#issuecomment-4040594735
X-GitHub-Login: Xarianne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@thiagokokada](https://github.com/thiagokokada), sorry to bother you, but https://github.com/zen-kernel/zen-kernel/releases/tag/v6.19.6-zen1 is out. So far, there are no reports of a severe regression on the vanilla 6.19.6 release, so 🤞🤞🤞 it might be stable. Highly recommend manually testing the 6.19.x-zen releases for now, since upstream vanilla was seeing an unusually high number of regressions.
> 
> **TL;DR**: 6.19.6 seems stable now, but we still probably shouldn't _YOLO_ it into unstable given the absolute history of 6.19.0 - 6.19.5.

Actually I reported the vanilla kernel to both Arch and Fedora with this regression, don't know if it was fixed for NixOS. It's not a Linux Zen thing, there is a patch but it hasn't been merged yet upstream.

I also saw two people on the NixOS Reddit reporting this issue on vanilla kernel but that was for 6.19.2.
