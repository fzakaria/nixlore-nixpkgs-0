From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dpdk: 26.03 -> 26.07
Date: Fri, 06 Nov 2026 22:15:51 +0000
Message-ID: <574412.c6697199761@nixpkgs.nixlore.dev>
In-Reply-To: <574412@nixpkgs.nixlore.dev>
References: <574412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574412#issuecomment-6697199761
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this may just be flaky tests, or load related. (my aarch64-linux is a VM on my Mac) As an aside, nixpkgs-review-gha making me look through the awful GHA log viewer is annoying. I wish it would post the normal log snippet on failures.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574412`
Commit: `d9ef79394cb20125c4f58ea7711d73d6e804486f`

---
### `x86_64-linux`

  ✅ 6 packages built:

- dpdk (linuxKernel.packages.linux_6_1.dpdk, linuxKernel.packages.linux_6_18.dpdk, linuxKernel.packages.linux_6_6.dpdk, linuxKernel.packages.linux_7_2.dpdk, linuxKernel.packages.linux_xanmod.dpdk, linuxKernel.packages.linux_xanmod_latest.dpdk, linuxKernel.packages.linux_xanmod_stable.dpdk, linuxKernel.packages.linux_zen.dpdk, linuxPackages.dpdk, linuxPackages_latest.dpdk, linuxPackages_xanmod.dpdk, linuxPackages_xanmod_latest.dpdk, linuxPackages_xanmod_stable.dpdk, linuxPackages_zen.dpdk, linuxKernel.packages.linux_6_12.dpdk)
- odp-dpdk (linuxPackages.odp-dpdk)
- pktgen (linuxPackages.pktgen)
- spdk
- openvswitch-dpdk
- vpp

---
### `aarch64-linux`

  ✅ 4 packages built:

- dpdk (linuxKernel.packages.linux_6_1.dpdk, linuxKernel.packages.linux_6_12.dpdk, linuxKernel.packages.linux_6_6.dpdk, linuxKernel.packages.linux_6_18.dpdk, linuxKernel.packages.linux_7_2.dpdk, linuxKernel.packages.linux_xanmod.dpdk, linuxKernel.packages.linux_xanmod_latest.dpdk, linuxKernel.packages.linux_xanmod_stable.dpdk, linuxKernel.packages.linux_zen.dpdk, linuxPackages.dpdk, linuxPackages_latest.dpdk, linuxPackages_xanmod.dpdk, linuxPackages_xanmod_latest.dpdk, linuxPackages_xanmod_stable.dpdk, linuxPackages_zen.dpdk)
- pktgen (linuxPackages.pktgen)
- openvswitch-dpdk
- vpp
