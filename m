From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] linux/common-config: enable media staging drivers
Date: Sun, 05 Oct 2025 09:53:27 +0000
Message-ID: <448782.r3302310372@nixpkgs.nixlore.dev>
In-Reply-To: <448782@nixpkgs.nixlore.dev>
References: <448782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448782#pullrequestreview-3302310372
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Not sure if a review by the original PR's author is useful...

I cherry-picked onto [current `nixos-25.05`](https://github.com/NixOS/nixpkgs/tree/3bcc93c5f7a4b30335d31f21e2f1281cba68c318):

- [x] `linuxPackages_{5_{4,10,15},6_{1,6,12,16}}.kernel.configfile` all build
- [x] `linuxPackages_6_12.kernel` builds and boots, the newly built module `dvb-ttpci` works fine with my "Hauppauge Nexus-S" dvb pci card (cf. https://github.com/NixOS/nixpkgs/pull/448768 ).

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
