From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iperf{2,3}: migrate to by-name, use finalAttrs, strictDeps, and structuredAttrs
Date: Fri, 12 Jun 2026 16:48:19 +0000
Message-ID: <531077.c4693328658@nixpkgs.nixlore.dev>
In-Reply-To: <531077@nixpkgs.nixlore.dev>
References: <531077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531077#issuecomment-4693328658
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531077`
Commit: [`91f3bd4ea006a124a27694368064f7adcae4db43`](https://github.com/NixOS/nixpkgs/commit/91f3bd4ea006a124a27694368064f7adcae4db43) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/91f3bd4ea006a124a27694368064f7adcae4db43..pull/531077/head))
Merge: [`5915d9b7bc4702f6603022ef97e0d5febb4e6efb`](https://github.com/NixOS/nixpkgs/commit/5915d9b7bc4702f6603022ef97e0d5febb4e6efb)

Logs: https://github.com/guylamar2006/nixpkgs-review-gha/actions/runs/27428739568/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- bcc (linuxKernel.packages.linux_5_10.bcc, linuxKernel.packages.linux_5_15.bcc, linuxKernel.packages.linux_6_1.bcc, linuxKernel.packages.linux_6_12.bcc, linuxKernel.packages.linux_6_18.bcc, linuxKernel.packages.linux_6_6.bcc, linuxKernel.packages.linux_7_0.bcc, linuxKernel.packages.linux_xanmod.bcc, linuxKernel.packages.linux_xanmod_latest.bcc, linuxKernel.packages.linux_xanmod_stable.bcc, linuxKernel.packages.linux_zen.bcc, linuxPackages.bcc, linuxPackages_latest.bcc, linuxPackages_xanmod.bcc, linuxPackages_xanmod_latest.bcc, linuxPackages_xanmod_stable.bcc, linuxPackages_zen.bcc, python313Packages.bcc)
- bpftrace (linuxKernel.packages.linux_5_10.bpftrace, linuxKernel.packages.linux_5_15.bpftrace, linuxKernel.packages.linux_6_1.bpftrace, linuxKernel.packages.linux_6_12.bpftrace, linuxKernel.packages.linux_6_18.bpftrace, linuxKernel.packages.linux_6_6.bpftrace, linuxKernel.packages.linux_7_0.bpftrace, linuxKernel.packages.linux_xanmod.bpftrace, linuxKernel.packages.linux_xanmod_latest.bpftrace, linuxKernel.packages.linux_xanmod_stable.bpftrace, linuxKernel.packages.linux_zen.bpftrace, linuxPackages.bpftrace, linuxPackages_latest.bpftrace, linuxPackages_xanmod.bpftrace, linuxPackages_xanmod_latest.bpftrace, linuxPackages_xanmod_stable.bpftrace, linuxPackages_zen.bpftrace)
- ebpf-usb
- fence
- hardinfo2
- iperf (iperf3)
- iperf2
- iperf3d
- oci-seccomp-bpf-hook (linuxPackages.oci-seccomp-bpf-hook)
- mininet (python313Packages.mininet-python)
- python313Packages.proton-vpn-daemon
- python314Packages.bcc
- python314Packages.mininet-python
- python314Packages.proton-vpn-daemon
- sockdump
- system76-scheduler

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- bcc (linuxKernel.packages.linux_5_10.bcc, linuxKernel.packages.linux_5_15.bcc, linuxKernel.packages.linux_6_1.bcc, linuxKernel.packages.linux_6_12.bcc, linuxKernel.packages.linux_6_18.bcc, linuxKernel.packages.linux_6_6.bcc, linuxKernel.packages.linux_7_0.bcc, linuxKernel.packages.linux_xanmod.bcc, linuxKernel.packages.linux_xanmod_latest.bcc, linuxKernel.packages.linux_xanmod_stable.bcc, linuxKernel.packages.linux_zen.bcc, linuxPackages.bcc, linuxPackages_latest.bcc, linuxPackages_xanmod.bcc, linuxPackages_xanmod_latest.bcc, linuxPackages_xanmod_stable.bcc, linuxPackages_zen.bcc, python313Packages.bcc)
- bpftrace (linuxKernel.packages.linux_5_10.bpftrace, linuxKernel.packages.linux_5_15.bpftrace, linuxKernel.packages.linux_6_1.bpftrace, linuxKernel.packages.linux_6_12.bpftrace, linuxKernel.packages.linux_6_18.bpftrace, linuxKernel.packages.linux_6_6.bpftrace, linuxKernel.packages.linux_7_0.bpftrace, linuxKernel.packages.linux_xanmod.bpftrace, linuxKernel.packages.linux_xanmod_latest.bpftrace, linuxKernel.packages.linux_xanmod_stable.bpftrace, linuxKernel.packages.linux_zen.bpftrace, linuxPackages.bpftrace, linuxPackages_latest.bpftrace, linuxPackages_xanmod.bpftrace, linuxPackages_xanmod_latest.bpftrace, linuxPackages_xanmod_stable.bpftrace, linuxPackages_zen.bpftrace)
- ebpf-usb
- fence
- hardinfo2
- iperf (iperf3)
- iperf2
- iperf3d
- oci-seccomp-bpf-hook (linuxPackages.oci-seccomp-bpf-hook)
- mininet (python313Packages.mininet-python)
- python313Packages.proton-vpn-daemon
- python314Packages.bcc
- python314Packages.mininet-python
- python314Packages.proton-vpn-daemon
- sockdump
- system76-scheduler

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- iperf (iperf3)
- iperf2
- iperf3d
