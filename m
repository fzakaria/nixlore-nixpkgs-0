From: "Go08er" <Go08er@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_zen: 6.19.5 introduces severe AMD IOMMU boot regression
Date: Wed, 04 Mar 2026 20:19:27 +0000
Message-ID: <496329.c4000039692@nixpkgs.nixlore.dev>
In-Reply-To: <496329@nixpkgs.nixlore.dev>
References: <496329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496329#issuecomment-4000039692
X-GitHub-Login: Go08er
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada, sorry to bother you, but https://github.com/zen-kernel/zen-kernel/releases/tag/v6.19.6-zen1 is out. So far, there are no reports of a severe regression on the vanilla 6.19.6 release, so 🤞🤞🤞 it might be stable. Highly recommend manually testing the 6.19.x-zen releases for now, since upstream vanilla was seeing an unusually high number of regressions.

**TL;DR**: 6.19.6 seems stable now, but we still probably shouldn't _YOLO_ it into unstable given the absolute history of 6.19.0 - 6.19.5.
