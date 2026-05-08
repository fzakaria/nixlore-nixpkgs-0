From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odp-dpdk: fix build with intel-ipsec-mb and gcc 15
Date: Fri, 08 May 2026 18:30:24 +0000
Message-ID: <518036.c4408909064@nixpkgs.nixlore.dev>
In-Reply-To: <518036@nixpkgs.nixlore.dev>
References: <518036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518036#issuecomment-4408909064
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ atool diff-x86_64-linux.zip --cat x86_64-linux/diff.json | jq .
{
  "added": [],
  "changed": [
    "linuxKernel.packages.linux_5_10.odp-dpdk.x86_64-linux",
    "linuxKernel.packages.linux_5_15.odp-dpdk.x86_64-linux",
    "linuxKernel.packages.linux_6_1.odp-dpdk.x86_64-linux",
    "linuxKernel.packages.linux_6_12.odp-dpdk.x86_64-linux",
    "linuxKernel.packages.linux_6_18.odp-dpdk.x86_64-linux",
    "linuxKernel.packages.linux_6_6.odp-dpdk.x86_64-linux",
    "linuxKernel.packages.linux_7_0.odp-dpdk.x86_64-linux",
    "linuxKernel.packages.linux_xanmod.odp-dpdk.x86_64-linux",
    "linuxKernel.packages.linux_xanmod_latest.odp-dpdk.x86_64-linux",
    "linuxKernel.packages.linux_xanmod_stable.odp-dpdk.x86_64-linux",
    "linuxKernel.packages.linux_zen.odp-dpdk.x86_64-linux",
    "linuxPackages.odp-dpdk.x86_64-linux",
    "linuxPackages_latest.odp-dpdk.x86_64-linux",
    "linuxPackages_xanmod.odp-dpdk.x86_64-linux",
    "linuxPackages_xanmod_latest.odp-dpdk.x86_64-linux",
    "linuxPackages_xanmod_stable.odp-dpdk.x86_64-linux",
    "linuxPackages_zen.odp-dpdk.x86_64-linux",
    "odp-dpdk.x86_64-linux",
    "release-checks"
  ],
  "rebuilds": [
    "linuxKernel.packages.linux_5_10.odp-dpdk.x86_64-linux",
    "linuxKernel.packages.linux_5_15.odp-dpdk.x86_64-linux",
    "linuxKernel.packages.linux_6_1.odp-dpdk.x86_64-linux",
    "linuxKernel.packages.linux_6_12.odp-dpdk.x86_64-linux",
    "linuxKernel.packages.linux_6_18.odp-dpdk.x86_64-linux",
    "linuxKernel.packages.linux_6_6.odp-dpdk.x86_64-linux",
    "linuxKernel.packages.linux_7_0.odp-dpdk.x86_64-linux",
    "linuxKernel.packages.linux_xanmod.odp-dpdk.x86_64-linux",
    "linuxKernel.packages.linux_xanmod_latest.odp-dpdk.x86_64-linux",
    "linuxKernel.packages.linux_xanmod_stable.odp-dpdk.x86_64-linux",
    "linuxKernel.packages.linux_zen.odp-dpdk.x86_64-linux",
    "linuxPackages.odp-dpdk.x86_64-linux",
    "linuxPackages_latest.odp-dpdk.x86_64-linux",
    "linuxPackages_xanmod.odp-dpdk.x86_64-linux",
    "linuxPackages_xanmod_latest.odp-dpdk.x86_64-linux",
    "linuxPackages_xanmod_stable.odp-dpdk.x86_64-linux",
    "linuxPackages_zen.odp-dpdk.x86_64-linux",
    "odp-dpdk.x86_64-linux",
    "release-checks"
  ],
  "removed": []
}
```

this explains why the eval number is so high. Are these perhaps blacklisted by nixpkgs-review now? :eyes:
