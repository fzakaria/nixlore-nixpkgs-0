From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cdemu: migrate to by-name and refactor definitions
Date: Mon, 20 Apr 2026 13:52:24 +0000
Message-ID: <458540.r4140596849@nixpkgs.nixlore.dev>
In-Reply-To: <458540@nixpkgs.nixlore.dev>
References: <458540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458540#pullrequestreview-4140596849
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! Looks good to me. Did not test on my machine, however.

Regarding the update scripts, I can see some package drift happening the next go around, e.g. bot opens a PR for libmirage which gets merged, but a vhba PR happens a cycle or two later, which doesn't get merged for another few weeks after that. Is it possible to have one update script at say `cdemu-daemon` that touches multiple separate derivations? That'd prevent the issue from happening, but also can open another can of worms.

Do you like the changes, @bendlas?

## `nixpkgs-review` result for [#458540](https://github.com/NixOS/nixpkgs/pull/458540)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458540`
Commit: [`97a402f9191b8f7f154c9c328bb367bf7d682837`](https://github.com/NixOS/nixpkgs/commit/97a402f9191b8f7f154c9c328bb367bf7d682837) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/97a402f9191b8f7f154c9c328bb367bf7d682837..pull/458540/head))
Merge: [`b93485617a21d034e3ea6b17b65cd9033b390510`](https://github.com/NixOS/nixpkgs/commit/b93485617a21d034e3ea6b17b65cd9033b390510)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/24669855423

---
### `x86_64-linux`

  :white_check_mark: 18 packages built:

- cdemu-client
- cdemu-daemon
- gcdemu
- highscore
- highscore-unwrapped
- image-analyzer
- libmirage
- linuxKernel.packages.linux_5_10.vhba
- linuxKernel.packages.linux_5_15.vhba
- linuxKernel.packages.linux_6_1.vhba
- linuxKernel.packages.linux_6_12.vhba
- linuxPackages.vhba (linuxKernel.packages.linux_6_18.vhba)
- linuxKernel.packages.linux_6_19.vhba
- linuxKernel.packages.linux_6_6.vhba
- linuxPackages_latest.vhba (linuxKernel.packages.linux_7_0.vhba)
- linuxPackages_xanmod.vhba (linuxKernel.packages.linux_xanmod.vhba)
- linuxPackages_xanmod_latest.vhba (linuxKernel.packages.linux_xanmod_latest.vhba, linuxPackages_xanmod_stable.vhba)
- linuxPackages_zen.vhba (linuxKernel.packages.linux_zen.vhba)

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- cdemu-client
- cdemu-daemon
- gcdemu
- highscore
- highscore-unwrapped
- image-analyzer
- libmirage
- linuxKernel.packages.linux_5_10.vhba
- linuxKernel.packages.linux_5_15.vhba
- linuxKernel.packages.linux_6_1.vhba
- linuxKernel.packages.linux_6_12.vhba
- linuxPackages.vhba (linuxKernel.packages.linux_6_18.vhba)
- linuxKernel.packages.linux_6_19.vhba
- linuxKernel.packages.linux_6_6.vhba
- linuxPackages_latest.vhba (linuxKernel.packages.linux_7_0.vhba)

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
