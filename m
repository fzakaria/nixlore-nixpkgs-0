From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.acer-wmi-battery: fix kernel module not loading
Date: Thu, 15 Oct 2026 15:30:29 +0000
Message-ID: <574499.c6195827117@nixpkgs.nixlore.dev>
In-Reply-To: <574499@nixpkgs.nixlore.dev>
References: <574499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574499#issuecomment-6195827117
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`49eb906`](https://github.com/Defelo/nixpkgs-review-gha/commit/49eb906bd8207a0a80613f963fbd9cc908518754))

Command: `nixpkgs-review pr 574499`
Commit: [`bdfc5c816903c1c0fee055b290e66eb20117ecd6`](https://github.com/NixOS/nixpkgs/commit/bdfc5c816903c1c0fee055b290e66eb20117ecd6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bdfc5c816903c1c0fee055b290e66eb20117ecd6..pull/574499/head))
Merge: [`64c946dcce33076bcff8537f5eb8691764dbbf3a`](https://github.com/NixOS/nixpkgs/commit/64c946dcce33076bcff8537f5eb8691764dbbf3a)

Triggered by @vicgeentor (95343562)
Logs: https://github.com/vicgeentor/nixpkgs-review-gha/actions/runs/38760102666/attempts/1

---
### `x86_64-linux`
:white_check_mark: 8 packages built:

- linuxKernel.packages.linux_6_1.acer-wmi-battery
- linuxKernel.packages.linux_6_12.acer-wmi-battery
- linuxKernel.packages.linux_6_6.acer-wmi-battery
- linuxPackages.acer-wmi-battery (linuxKernel.packages.linux_6_18.acer-wmi-battery)
- linuxPackages_latest.acer-wmi-battery (linuxKernel.packages.linux_7_2.acer-wmi-battery)
- linuxPackages_xanmod_latest.acer-wmi-battery (linuxKernel.packages.linux_xanmod_latest.acer-wmi-battery, linuxPackages_xanmod_stable.acer-wmi-battery)
- linuxPackages_xanmod.acer-wmi-battery (linuxKernel.packages.linux_xanmod.acer-wmi-battery)
- linuxPackages_zen.acer-wmi-battery (linuxKernel.packages.linux_zen.acer-wmi-battery)

---
### `aarch64-linux`
:x: 5 packages failed to build:

- linuxKernel.packages.linux_6_1.acer-wmi-battery
- linuxKernel.packages.linux_6_6.acer-wmi-battery
- linuxKernel.packages.linux_6_12.acer-wmi-battery
- linuxPackages_latest.acer-wmi-battery (linuxKernel.packages.linux_7_2.acer-wmi-battery)
- linuxPackages.acer-wmi-battery (linuxKernel.packages.linux_6_18.acer-wmi-battery)

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
