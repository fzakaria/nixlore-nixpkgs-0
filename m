From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.34.0 -> 1.35.0
Date: Tue, 13 Jan 2026 12:36:44 +0000
Message-ID: <479655.c3744108371@nixpkgs.nixlore.dev>
In-Reply-To: <479655@nixpkgs.nixlore.dev>
References: <479655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479655#issuecomment-3744108371
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479655`
Commit: [`977864e85efc5206154ad1a24a0b3a01e0d9c256`](https://github.com/NixOS/nixpkgs/commit/977864e85efc5206154ad1a24a0b3a01e0d9c256) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/977864e85efc5206154ad1a24a0b3a01e0d9c256..pull/479655/head))
Merge: [`9219afe4a070b923ab1d752195180f5b7ac4ba98`](https://github.com/NixOS/nixpkgs/commit/9219afe4a070b923ab1d752195180f5b7ac4ba98)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/20956298607

---
### `x86_64-linux`

  :x: 1 package failed to build:

- linuxPackages_lqx.bcachefs (linuxKernel.packages.linux_lqx.bcachefs)

  :white_check_mark: 17 packages built:

- bcachefs-tools
- bcachefs-tools.dkms
- calamares
- calamares-nixos
- calamares.debug
- gparted-full
- kdePackages.kpmcore
- kdePackages.kpmcore.debug
- kdePackages.kpmcore.dev
- kdePackages.kpmcore.devtools
- kdePackages.partitionmanager
- kdePackages.partitionmanager.debug
- kdePackages.partitionmanager.dev
- kdePackages.partitionmanager.devtools
- linuxPackages_latest.bcachefs (linuxKernel.packages.linux_6_18.bcachefs)
- linuxPackages_xanmod_latest.bcachefs (linuxKernel.packages.linux_xanmod_latest.bcachefs, linuxPackages_xanmod_stable.bcachefs)
- linuxPackages_zen.bcachefs (linuxKernel.packages.linux_zen.bcachefs)

---

Error logs: `x86_64-linux`

linuxPackages_lqx.bcachefs
<pre>  CC [M]  src/fs/bcachefs/data/reflink.o
  CC [M]  src/fs/bcachefs/data/update.o
  CC [M]  src/fs/bcachefs/data/write.o
  CC [M]  src/fs/bcachefs/debug/debug.o
src/fs/bcachefs/data/write.c: In function &#x27;__wp_update_state&#x27;:
src/fs/bcachefs/data/write.c:657:32: error: &#x27;struct task_struct&#x27; has no member named &#x27;se&#x27;
  657 |                 u64 runtime = p-&gt;se.sum_exec_runtime +
      |                                ^~
src/fs/bcachefs/data/write.c:658:33: error: &#x27;struct task_struct&#x27; has no member named &#x27;se&#x27;
  658 |                         (now - p-&gt;se.exec_start);
      |                                 ^~
make[5]: *** [/nix/store/an30gvrd4n36q08x7f1f8dspqxy3bida-linux-lqx-6.18.4-dev/lib/modules/6.18.4-lqx1/source/scripts/Makefile.build:287: src/fs/bcachefs/data/write.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/an30gvrd4n36q08x7f1f8dspqxy3bida-linux-lqx-6.18.4-dev/lib/modules/6.18.4-lqx1/source/scripts/Makefile.build:544: src/fs/bcachefs] Error 2
make[3]: *** [/nix/store/an30gvrd4n36q08x7f1f8dspqxy3bida-linux-lqx-6.18.4-dev/lib/modules/6.18.4-lqx1/source/Makefile:2008: .] Error 2
make[2]: *** [/nix/store/an30gvrd4n36q08x7f1f8dspqxy3bida-linux-lqx-6.18.4-dev/lib/modules/6.18.4-lqx1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/bcachefs-tools-1.35.0-dkms&#x27;
make[1]: *** [/nix/store/an30gvrd4n36q08x7f1f8dspqxy3bida-linux-lqx-6.18.4-dev/lib/modules/6.18.4-lqx1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/an30gvrd4n36q08x7f1f8dspqxy3bida-linux-lqx-6.18.4-dev/lib/modules/6.18.4-lqx1/build&#x27;
make: *** [Makefile:9: default] Error 2</pre>

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- bcachefs-tools
- bcachefs-tools.dkms
- calamares
- calamares-nixos
- calamares.debug
- gparted-full
- kdePackages.kpmcore
- kdePackages.kpmcore.debug
- kdePackages.kpmcore.dev
- kdePackages.kpmcore.devtools
- kdePackages.partitionmanager
- kdePackages.partitionmanager.debug
- kdePackages.partitionmanager.dev
- kdePackages.partitionmanager.devtools
- linuxPackages_latest.bcachefs (linuxKernel.packages.linux_6_18.bcachefs)

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
