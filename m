From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dpdk: 26.03 -> 26.07
Date: Fri, 06 Nov 2026 22:12:47 +0000
Message-ID: <574412.c6697149299@nixpkgs.nixlore.dev>
In-Reply-To: <574412@nixpkgs.nixlore.dev>
References: <574412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574412#issuecomment-6697149299
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574412`
Commit: `d9ef79394cb20125c4f58ea7711d73d6e804486f`

---
### `x86_64-linux`

  ✅ 6 packages built:

- dpdk (linuxKernel.packages.linux_6_1.dpdk, linuxKernel.packages.linux_6_18.dpdk, linuxKernel.packages.linux_6_6.dpdk, linuxKernel.packages.linux_6_12.dpdk, linuxKernel.packages.linux_7_2.dpdk, linuxKernel.packages.linux_xanmod.dpdk, linuxKernel.packages.linux_xanmod_latest.dpdk, linuxKernel.packages.linux_xanmod_stable.dpdk, linuxKernel.packages.linux_zen.dpdk, linuxPackages.dpdk, linuxPackages_latest.dpdk, linuxPackages_xanmod.dpdk, linuxPackages_xanmod_latest.dpdk, linuxPackages_xanmod_stable.dpdk, linuxPackages_zen.dpdk)
- odp-dpdk (linuxPackages.odp-dpdk)
- pktgen (linuxPackages.pktgen)
- spdk
- openvswitch-dpdk
- vpp

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- openvswitch-dpdk

  ✅ 3 packages built:

- dpdk (linuxKernel.packages.linux_6_1.dpdk, linuxKernel.packages.linux_6_12.dpdk, linuxKernel.packages.linux_6_18.dpdk, linuxKernel.packages.linux_6_6.dpdk, linuxKernel.packages.linux_7_2.dpdk, linuxKernel.packages.linux_xanmod.dpdk, linuxKernel.packages.linux_xanmod_latest.dpdk, linuxKernel.packages.linux_xanmod_stable.dpdk, linuxKernel.packages.linux_zen.dpdk, linuxPackages.dpdk, linuxPackages_latest.dpdk, linuxPackages_xanmod.dpdk, linuxPackages_xanmod_latest.dpdk, linuxPackages_xanmod_stable.dpdk, linuxPackages_zen.dpdk)
- pktgen (linuxPackages.pktgen)
- vpp

---

openvswitch-dpdk
<pre>2026-11-06T21:59:45.134Z|00002|ovs_rcu(urcu3)|WARN|blocked 10010 ms waiting for pmd-c00/id:9 to quiesce
2026-11-06T21:59:45.134Z|00003|ovs_rcu(urcu3)|WARN|blocked 10010 ms waiting for pmd-c00/id:9 to quiesce
2026-11-06T21:59:45.134Z|00004|ovs_rcu(urcu3)|WARN|blocked 10010 ms waiting for pmd-c00/id:9 to quiesce
2026-11-06T21:59:45.149Z|00005|ovs_rcu(urcu3)|WARN|blocked 10007 ms waiting for pmd-c00/id:9 to quiesce
2026-11-06T21:59:45.149Z|00006|ovs_rcu(urcu3)|WARN|blocked 10007 ms waiting for pmd-c00/id:9 to quiesce
2026-11-06T21:59:45.149Z|00007|ovs_rcu(urcu3)|WARN|blocked 10007 ms waiting for pmd-c00/id:9 to quiesce
2026-11-06T21:59:45.149Z|00008|ovs_rcu(urcu3)|WARN|blocked 10007 ms waiting for pmd-c00/id:9 to quiesce
2026-11-06T21:59:45.871Z|00101|unixctl|DBG|replying with success, id=0: &quot;&quot;warped&quot;&quot;
2026-11-06T22:00:16.387Z|00102|unixctl|DBG|received request exit[&quot;--cleanup&quot;], id=0
2026-11-06T22:00:16.388Z|00103|bridge|INFO|bridge br0: deleted interface br0 on port 65534
2026-11-06T22:00:16.394Z|00104|bridge|INFO|bridge br0: deleted interface p0 on port 1
2026-11-06T22:00:16.406Z|00008|dpif_netdev(pmd-c00/id:9)|DBG|Core 0 processing port &#x27;p0&#x27; with queue-id 2
2026-11-06T22:00:16.406Z|00009|dpif_netdev(pmd-c00/id:9)|DBG|Core 0 processing port &#x27;p0&#x27; with queue-id 0
2026-11-06T22:00:16.406Z|00010|dpif_netdev(pmd-c00/id:9)|DBG|Core 0 processing port &#x27;p0&#x27; with queue-id 1
2026-11-06T22:00:16.406Z|00105|dpif_netdev|INFO|Performing pmd to rx queue assignment using cycles algorithm.
2026-11-06T22:00:16.406Z|00106|dpif_netdev|INFO|Core  0 on numa node 0 assigned port &#x27;p0&#x27; rx queue 0 (measured processing cycles 0).
2026-11-06T22:00:16.406Z|00107|dpif_netdev|INFO|Core  0 on numa node 0 assigned port &#x27;p0&#x27; rx queue 1 (measured processing cycles 0).
2026-11-06T22:00:16.406Z|00108|dpif_netdev|INFO|Core  0 on numa node 0 assigned port &#x27;p0&#x27; rx queue 2 (measured processing cycles 0).
2026-11-06T22:00:16.413Z|00109|dpif_netdev|INFO|PMD thread on numa_id: 0, core id:  0 destroyed.
2026-11-06T22:00:16.426Z|00110|unixctl|DBG|replying with success, id=0: &quot;&quot;&quot;&quot;</pre>
