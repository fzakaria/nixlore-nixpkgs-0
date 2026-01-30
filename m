From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iperf: split dev & lib outputs
Date: Fri, 30 Jan 2026 17:13:32 +0000
Message-ID: <485341.c3824788497@nixpkgs.nixlore.dev>
In-Reply-To: <485341@nixpkgs.nixlore.dev>
References: <485341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485341#issuecomment-3824788497
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485341`
Commit: [`447a66f3e45c2a52bd27df461c596ea13aac919b`](https://github.com/NixOS/nixpkgs/commit/447a66f3e45c2a52bd27df461c596ea13aac919b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/447a66f3e45c2a52bd27df461c596ea13aac919b..pull/485341/head))
Merge: [`d741fdcf269b9fb2ae9d6854a101de5117ec5e95`](https://github.com/NixOS/nixpkgs/commit/d741fdcf269b9fb2ae9d6854a101de5117ec5e95)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/21523429342

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- picosnitch
- picosnitch.dist

  :white_check_mark: 24 packages built:

- bcc (linuxKernel.packages.linux_5_10.bcc, linuxKernel.packages.linux_5_15.bcc, linuxKernel.packages.linux_6_1.bcc, linuxKernel.packages.linux_6_12.bcc, linuxKernel.packages.linux_6_12_hardened.bcc, linuxKernel.packages.linux_6_18.bcc, linuxKernel.packages.linux_6_6.bcc, linuxKernel.packages.linux_hardened.bcc, linuxKernel.packages.linux_lqx.bcc, linuxKernel.packages.linux_xanmod.bcc, linuxKernel.packages.linux_xanmod_latest.bcc, linuxKernel.packages.linux_xanmod_stable.bcc, linuxKernel.packages.linux_zen.bcc, linuxPackages.bcc, linuxPackages_latest.bcc, linuxPackages_lqx.bcc, linuxPackages_xanmod.bcc, linuxPackages_xanmod_latest.bcc, linuxPackages_xanmod_stable.bcc, linuxPackages_zen.bcc, python313Packages.bcc)
- bcc.man (linuxKernel.packages.linux_5_10.bcc.man, linuxKernel.packages.linux_5_15.bcc.man, linuxKernel.packages.linux_6_1.bcc.man, linuxKernel.packages.linux_6_12.bcc.man, linuxKernel.packages.linux_6_12_hardened.bcc.man, linuxKernel.packages.linux_6_18.bcc.man, linuxKernel.packages.linux_6_6.bcc.man, linuxKernel.packages.linux_hardened.bcc.man, linuxKernel.packages.linux_lqx.bcc.man, linuxKernel.packages.linux_xanmod.bcc.man, linuxKernel.packages.linux_xanmod_latest.bcc.man, linuxKernel.packages.linux_xanmod_stable.bcc.man, linuxKernel.packages.linux_zen.bcc.man, linuxPackages.bcc.man, linuxPackages_latest.bcc.man, linuxPackages_lqx.bcc.man, linuxPackages_xanmod.bcc.man, linuxPackages_xanmod_latest.bcc.man, linuxPackages_xanmod_stable.bcc.man, linuxPackages_zen.bcc.man, python313Packages.bcc.man)
- bpftrace (linuxKernel.packages.linux_5_10.bpftrace, linuxKernel.packages.linux_5_15.bpftrace, linuxKernel.packages.linux_6_1.bpftrace, linuxKernel.packages.linux_6_12.bpftrace, linuxKernel.packages.linux_6_12_hardened.bpftrace, linuxKernel.packages.linux_6_18.bpftrace, linuxKernel.packages.linux_6_6.bpftrace, linuxKernel.packages.linux_hardened.bpftrace, linuxKernel.packages.linux_lqx.bpftrace, linuxKernel.packages.linux_xanmod.bpftrace, linuxKernel.packages.linux_xanmod_latest.bpftrace, linuxKernel.packages.linux_xanmod_stable.bpftrace, linuxKernel.packages.linux_zen.bpftrace, linuxPackages.bpftrace, linuxPackages_latest.bpftrace, linuxPackages_lqx.bpftrace, linuxPackages_xanmod.bpftrace, linuxPackages_xanmod_latest.bpftrace, linuxPackages_xanmod_stable.bpftrace, linuxPackages_zen.bpftrace)
- bpftrace.man (linuxKernel.packages.linux_5_10.bpftrace.man, linuxKernel.packages.linux_5_15.bpftrace.man, linuxKernel.packages.linux_6_1.bpftrace.man, linuxKernel.packages.linux_6_12.bpftrace.man, linuxKernel.packages.linux_6_12_hardened.bpftrace.man, linuxKernel.packages.linux_6_18.bpftrace.man, linuxKernel.packages.linux_6_6.bpftrace.man, linuxKernel.packages.linux_hardened.bpftrace.man, linuxKernel.packages.linux_lqx.bpftrace.man, linuxKernel.packages.linux_xanmod.bpftrace.man, linuxKernel.packages.linux_xanmod_latest.bpftrace.man, linuxKernel.packages.linux_xanmod_stable.bpftrace.man, linuxKernel.packages.linux_zen.bpftrace.man, linuxPackages.bpftrace.man, linuxPackages_latest.bpftrace.man, linuxPackages_lqx.bpftrace.man, linuxPackages_xanmod.bpftrace.man, linuxPackages_xanmod_latest.bpftrace.man, linuxPackages_xanmod_stable.bpftrace.man, linuxPackages_zen.bpftrace.man)
- ebpf-usb
- hardinfo2
- iperf (iperf3)
- iperf.dev (iperf3.dev)
- iperf.lib (iperf3.lib)
- iperf.man (iperf3.man)
- iperf3d
- oci-seccomp-bpf-hook (linuxPackages.oci-seccomp-bpf-hook)
- oci-seccomp-bpf-hook.man (linuxPackages.oci-seccomp-bpf-hook.man)
- mininet
- mininet.py (python313Packages.mininet-python, python313Packages.mininet-python.py)
- python313Packages.proton-vpn-daemon
- python313Packages.proton-vpn-daemon.dist
- python314Packages.bcc
- python314Packages.bcc.man
- python314Packages.mininet-python (python314Packages.mininet-python.py)
- python314Packages.proton-vpn-daemon
- python314Packages.proton-vpn-daemon.dist
- sockdump
- system76-scheduler

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- picosnitch
- picosnitch.dist

  :white_check_mark: 24 packages built:

- bcc (linuxKernel.packages.linux_5_10.bcc, linuxKernel.packages.linux_5_15.bcc, linuxKernel.packages.linux_6_1.bcc, linuxKernel.packages.linux_6_12.bcc, linuxKernel.packages.linux_6_12_hardened.bcc, linuxKernel.packages.linux_6_18.bcc, linuxKernel.packages.linux_6_6.bcc, linuxKernel.packages.linux_hardened.bcc, linuxKernel.packages.linux_lqx.bcc, linuxKernel.packages.linux_xanmod.bcc, linuxKernel.packages.linux_xanmod_latest.bcc, linuxKernel.packages.linux_xanmod_stable.bcc, linuxKernel.packages.linux_zen.bcc, linuxPackages.bcc, linuxPackages_latest.bcc, linuxPackages_lqx.bcc, linuxPackages_xanmod.bcc, linuxPackages_xanmod_latest.bcc, linuxPackages_xanmod_stable.bcc, linuxPackages_zen.bcc, python313Packages.bcc)
- bcc.man (linuxKernel.packages.linux_5_10.bcc.man, linuxKernel.packages.linux_5_15.bcc.man, linuxKernel.packages.linux_6_1.bcc.man, linuxKernel.packages.linux_6_12.bcc.man, linuxKernel.packages.linux_6_12_hardened.bcc.man, linuxKernel.packages.linux_6_18.bcc.man, linuxKernel.packages.linux_6_6.bcc.man, linuxKernel.packages.linux_hardened.bcc.man, linuxKernel.packages.linux_lqx.bcc.man, linuxKernel.packages.linux_xanmod.bcc.man, linuxKernel.packages.linux_xanmod_latest.bcc.man, linuxKernel.packages.linux_xanmod_stable.bcc.man, linuxKernel.packages.linux_zen.bcc.man, linuxPackages.bcc.man, linuxPackages_latest.bcc.man, linuxPackages_lqx.bcc.man, linuxPackages_xanmod.bcc.man, linuxPackages_xanmod_latest.bcc.man, linuxPackages_xanmod_stable.bcc.man, linuxPackages_zen.bcc.man, python313Packages.bcc.man)
- bpftrace (linuxKernel.packages.linux_5_10.bpftrace, linuxKernel.packages.linux_5_15.bpftrace, linuxKernel.packages.linux_6_1.bpftrace, linuxKernel.packages.linux_6_12.bpftrace, linuxKernel.packages.linux_6_12_hardened.bpftrace, linuxKernel.packages.linux_6_18.bpftrace, linuxKernel.packages.linux_6_6.bpftrace, linuxKernel.packages.linux_hardened.bpftrace, linuxKernel.packages.linux_lqx.bpftrace, linuxKernel.packages.linux_xanmod.bpftrace, linuxKernel.packages.linux_xanmod_latest.bpftrace, linuxKernel.packages.linux_xanmod_stable.bpftrace, linuxKernel.packages.linux_zen.bpftrace, linuxPackages.bpftrace, linuxPackages_latest.bpftrace, linuxPackages_lqx.bpftrace, linuxPackages_xanmod.bpftrace, linuxPackages_xanmod_latest.bpftrace, linuxPackages_xanmod_stable.bpftrace, linuxPackages_zen.bpftrace)
- bpftrace.man (linuxKernel.packages.linux_5_10.bpftrace.man, linuxKernel.packages.linux_5_15.bpftrace.man, linuxKernel.packages.linux_6_1.bpftrace.man, linuxKernel.packages.linux_6_12.bpftrace.man, linuxKernel.packages.linux_6_12_hardened.bpftrace.man, linuxKernel.packages.linux_6_18.bpftrace.man, linuxKernel.packages.linux_6_6.bpftrace.man, linuxKernel.packages.linux_hardened.bpftrace.man, linuxKernel.packages.linux_lqx.bpftrace.man, linuxKernel.packages.linux_xanmod.bpftrace.man, linuxKernel.packages.linux_xanmod_latest.bpftrace.man, linuxKernel.packages.linux_xanmod_stable.bpftrace.man, linuxKernel.packages.linux_zen.bpftrace.man, linuxPackages.bpftrace.man, linuxPackages_latest.bpftrace.man, linuxPackages_lqx.bpftrace.man, linuxPackages_xanmod.bpftrace.man, linuxPackages_xanmod_latest.bpftrace.man, linuxPackages_xanmod_stable.bpftrace.man, linuxPackages_zen.bpftrace.man)
- ebpf-usb
- hardinfo2
- iperf (iperf3)
- iperf.dev (iperf3.dev)
- iperf.lib (iperf3.lib)
- iperf.man (iperf3.man)
- iperf3d
- oci-seccomp-bpf-hook (linuxPackages.oci-seccomp-bpf-hook)
- oci-seccomp-bpf-hook.man (linuxPackages.oci-seccomp-bpf-hook.man)
- mininet
- mininet.py (python313Packages.mininet-python, python313Packages.mininet-python.py)
- python313Packages.proton-vpn-daemon
- python313Packages.proton-vpn-daemon.dist
- python314Packages.bcc
- python314Packages.bcc.man
- python314Packages.mininet-python (python314Packages.mininet-python.py)
- python314Packages.proton-vpn-daemon
- python314Packages.proton-vpn-daemon.dist
- sockdump
- system76-scheduler

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- iperf (iperf3)
- iperf.dev (iperf3.dev)
- iperf.lib (iperf3.lib)
- iperf.man (iperf3.man)
- iperf3d

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- iperf (iperf3)
- iperf.dev (iperf3.dev)
- iperf.lib (iperf3.lib)
- iperf.man (iperf3.man)
- iperf3d
