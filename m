From: "cbrxyz" <cbrxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iperf3: 3.20 -> 3.21
Date: Sun, 31 May 2026 16:00:03 +0000
Message-ID: <526398.c4587230352@nixpkgs.nixlore.dev>
In-Reply-To: <526398@nixpkgs.nixlore.dev>
References: <526398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526398#issuecomment-4587230352
X-GitHub-Login: cbrxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526398`
Commit: [`1e1e98bc1f3816ef94451dc76754866e4f25db51`](https://github.com/NixOS/nixpkgs/commit/1e1e98bc1f3816ef94451dc76754866e4f25db51) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e1e98bc1f3816ef94451dc76754866e4f25db51..pull/526398/head))
Merge: [`ad3f22368b021aba129311b3ba04a4270df10abc`](https://github.com/NixOS/nixpkgs/commit/ad3f22368b021aba129311b3ba04a4270df10abc)

Logs: https://github.com/cbrxyz/nixpkgs-review-gha/actions/runs/26716924423

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- picosnitch
- picosnitch.dist

  :white_check_mark: 25 packages built:

- bcc (linuxKernel.packages.linux_5_10.bcc, linuxKernel.packages.linux_5_15.bcc, linuxKernel.packages.linux_6_1.bcc, linuxKernel.packages.linux_6_12.bcc, linuxKernel.packages.linux_6_18.bcc, linuxKernel.packages.linux_6_6.bcc, linuxKernel.packages.linux_7_0.bcc, linuxKernel.packages.linux_xanmod.bcc, linuxKernel.packages.linux_xanmod_latest.bcc, linuxKernel.packages.linux_xanmod_stable.bcc, linuxKernel.packages.linux_zen.bcc, linuxPackages.bcc, linuxPackages_latest.bcc, linuxPackages_xanmod.bcc, linuxPackages_xanmod_latest.bcc, linuxPackages_xanmod_stable.bcc, linuxPackages_zen.bcc, python313Packages.bcc)
- bcc.man (linuxKernel.packages.linux_5_10.bcc.man, linuxKernel.packages.linux_5_15.bcc.man, linuxKernel.packages.linux_6_1.bcc.man, linuxKernel.packages.linux_6_12.bcc.man, linuxKernel.packages.linux_6_18.bcc.man, linuxKernel.packages.linux_6_6.bcc.man, linuxKernel.packages.linux_7_0.bcc.man, linuxKernel.packages.linux_xanmod.bcc.man, linuxKernel.packages.linux_xanmod_latest.bcc.man, linuxKernel.packages.linux_xanmod_stable.bcc.man, linuxKernel.packages.linux_zen.bcc.man, linuxPackages.bcc.man, linuxPackages_latest.bcc.man, linuxPackages_xanmod.bcc.man, linuxPackages_xanmod_latest.bcc.man, linuxPackages_xanmod_stable.bcc.man, linuxPackages_zen.bcc.man, python313Packages.bcc.man)
- bpftrace (linuxKernel.packages.linux_5_10.bpftrace, linuxKernel.packages.linux_5_15.bpftrace, linuxKernel.packages.linux_6_1.bpftrace, linuxKernel.packages.linux_6_12.bpftrace, linuxKernel.packages.linux_6_18.bpftrace, linuxKernel.packages.linux_6_6.bpftrace, linuxKernel.packages.linux_7_0.bpftrace, linuxKernel.packages.linux_xanmod.bpftrace, linuxKernel.packages.linux_xanmod_latest.bpftrace, linuxKernel.packages.linux_xanmod_stable.bpftrace, linuxKernel.packages.linux_zen.bpftrace, linuxPackages.bpftrace, linuxPackages_latest.bpftrace, linuxPackages_xanmod.bpftrace, linuxPackages_xanmod_latest.bpftrace, linuxPackages_xanmod_stable.bpftrace, linuxPackages_zen.bpftrace)
- bpftrace.man (linuxKernel.packages.linux_5_10.bpftrace.man, linuxKernel.packages.linux_5_15.bpftrace.man, linuxKernel.packages.linux_6_1.bpftrace.man, linuxKernel.packages.linux_6_12.bpftrace.man, linuxKernel.packages.linux_6_18.bpftrace.man, linuxKernel.packages.linux_6_6.bpftrace.man, linuxKernel.packages.linux_7_0.bpftrace.man, linuxKernel.packages.linux_xanmod.bpftrace.man, linuxKernel.packages.linux_xanmod_latest.bpftrace.man, linuxKernel.packages.linux_xanmod_stable.bpftrace.man, linuxKernel.packages.linux_zen.bpftrace.man, linuxPackages.bpftrace.man, linuxPackages_latest.bpftrace.man, linuxPackages_xanmod.bpftrace.man, linuxPackages_xanmod_latest.bpftrace.man, linuxPackages_xanmod_stable.bpftrace.man, linuxPackages_zen.bpftrace.man)
- ebpf-usb
- fence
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

  :white_check_mark: 25 packages built:

- bcc (linuxKernel.packages.linux_5_10.bcc, linuxKernel.packages.linux_5_15.bcc, linuxKernel.packages.linux_6_1.bcc, linuxKernel.packages.linux_6_12.bcc, linuxKernel.packages.linux_6_18.bcc, linuxKernel.packages.linux_6_6.bcc, linuxKernel.packages.linux_7_0.bcc, linuxKernel.packages.linux_xanmod.bcc, linuxKernel.packages.linux_xanmod_latest.bcc, linuxKernel.packages.linux_xanmod_stable.bcc, linuxKernel.packages.linux_zen.bcc, linuxPackages.bcc, linuxPackages_latest.bcc, linuxPackages_xanmod.bcc, linuxPackages_xanmod_latest.bcc, linuxPackages_xanmod_stable.bcc, linuxPackages_zen.bcc, python313Packages.bcc)
- bcc.man (linuxKernel.packages.linux_5_10.bcc.man, linuxKernel.packages.linux_5_15.bcc.man, linuxKernel.packages.linux_6_1.bcc.man, linuxKernel.packages.linux_6_12.bcc.man, linuxKernel.packages.linux_6_18.bcc.man, linuxKernel.packages.linux_6_6.bcc.man, linuxKernel.packages.linux_7_0.bcc.man, linuxKernel.packages.linux_xanmod.bcc.man, linuxKernel.packages.linux_xanmod_latest.bcc.man, linuxKernel.packages.linux_xanmod_stable.bcc.man, linuxKernel.packages.linux_zen.bcc.man, linuxPackages.bcc.man, linuxPackages_latest.bcc.man, linuxPackages_xanmod.bcc.man, linuxPackages_xanmod_latest.bcc.man, linuxPackages_xanmod_stable.bcc.man, linuxPackages_zen.bcc.man, python313Packages.bcc.man)
- bpftrace (linuxKernel.packages.linux_5_10.bpftrace, linuxKernel.packages.linux_5_15.bpftrace, linuxKernel.packages.linux_6_1.bpftrace, linuxKernel.packages.linux_6_12.bpftrace, linuxKernel.packages.linux_6_18.bpftrace, linuxKernel.packages.linux_6_6.bpftrace, linuxKernel.packages.linux_7_0.bpftrace, linuxKernel.packages.linux_xanmod.bpftrace, linuxKernel.packages.linux_xanmod_latest.bpftrace, linuxKernel.packages.linux_xanmod_stable.bpftrace, linuxKernel.packages.linux_zen.bpftrace, linuxPackages.bpftrace, linuxPackages_latest.bpftrace, linuxPackages_xanmod.bpftrace, linuxPackages_xanmod_latest.bpftrace, linuxPackages_xanmod_stable.bpftrace, linuxPackages_zen.bpftrace)
- bpftrace.man (linuxKernel.packages.linux_5_10.bpftrace.man, linuxKernel.packages.linux_5_15.bpftrace.man, linuxKernel.packages.linux_6_1.bpftrace.man, linuxKernel.packages.linux_6_12.bpftrace.man, linuxKernel.packages.linux_6_18.bpftrace.man, linuxKernel.packages.linux_6_6.bpftrace.man, linuxKernel.packages.linux_7_0.bpftrace.man, linuxKernel.packages.linux_xanmod.bpftrace.man, linuxKernel.packages.linux_xanmod_latest.bpftrace.man, linuxKernel.packages.linux_xanmod_stable.bpftrace.man, linuxKernel.packages.linux_zen.bpftrace.man, linuxPackages.bpftrace.man, linuxPackages_latest.bpftrace.man, linuxPackages_xanmod.bpftrace.man, linuxPackages_xanmod_latest.bpftrace.man, linuxPackages_xanmod_stable.bpftrace.man, linuxPackages_zen.bpftrace.man)
- ebpf-usb
- fence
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
