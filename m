From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmware-workstation: 17.6.4 -> 25H2u1
Date: Mon, 09 Mar 2026 09:38:17 +0000
Message-ID: <495055.c4022432630@nixpkgs.nixlore.dev>
In-Reply-To: <495055@nixpkgs.nixlore.dev>
References: <495055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495055#issuecomment-4022432630
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495055`
Commit: [`4fce4d008099f6f6a2af12cb48269dab2f8bd653`](https://github.com/NixOS/nixpkgs/commit/4fce4d008099f6f6a2af12cb48269dab2f8bd653) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4fce4d008099f6f6a2af12cb48269dab2f8bd653..pull/495055/head))
Merge: [`430752f3db291240e987811e076d97756ff8c26a`](https://github.com/NixOS/nixpkgs/commit/430752f3db291240e987811e076d97756ff8c26a)

Logs: https://github.com/axodentally/nixpkgs-review-gha/actions/runs/22847033222

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vmware-workstation

  :white_check_mark: 12 packages built:

- linuxKernel.packages.linux_5_10.vmware
- linuxKernel.packages.linux_5_15.vmware
- linuxKernel.packages.linux_6_1.vmware
- linuxKernel.packages.linux_6_12.vmware
- linuxKernel.packages.linux_hardened.vmware (linuxKernel.packages.linux_6_12_hardened.vmware)
- linuxPackages.vmware (linuxKernel.packages.linux_6_18.vmware)
- linuxPackages_latest.vmware (linuxKernel.packages.linux_6_19.vmware)
- linuxKernel.packages.linux_6_6.vmware
- linuxPackages_lqx.vmware (linuxKernel.packages.linux_lqx.vmware)
- linuxPackages_xanmod.vmware (linuxKernel.packages.linux_xanmod.vmware)
- linuxPackages_xanmod_latest.vmware (linuxKernel.packages.linux_xanmod_latest.vmware, linuxPackages_xanmod_stable.vmware)
- linuxPackages_zen.vmware (linuxKernel.packages.linux_zen.vmware)

---

Error logs: `x86_64-linux`

vmware-workstation
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
bwrap: setting up uid map: Permission denied</pre>

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
