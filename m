From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bcachefs-tools: 1.31.0 -> 1.31.3, nixos/bcachefs: Use out-of-tree module.
Date: Sat, 20 Sep 2025 01:50:15 +0000
Message-ID: <444428.c3314387625@nixpkgs.nixlore.dev>
In-Reply-To: <444428@nixpkgs.nixlore.dev>
References: <444428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444428#issuecomment-3314387625
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444428`
Commit: [`1b675189448bc489c96182a7a597c14d0c37265a`](https://github.com/NixOS/nixpkgs/commit/1b675189448bc489c96182a7a597c14d0c37265a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1b675189448bc489c96182a7a597c14d0c37265a..pull/444428/head))
Merge: [`41d04e7e9b7a5bcb4c5ba265c1c36900c0650dfa`](https://github.com/NixOS/nixpkgs/commit/41d04e7e9b7a5bcb4c5ba265c1c36900c0650dfa)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/17869512367

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- linuxPackages_lqx.bcachefs (linuxKernel.packages.linux_lqx.bcachefs)

  :white_check_mark: 6 packages built:

- bcachefs-tools
- bcachefs-tools.dkms
- linuxPackages_latest.bcachefs (linuxKernel.packages.linux_6_16.bcachefs)
- linuxPackages_latest-libre.bcachefs (linuxKernel.packages.linux_latest_libre.bcachefs)
- linuxPackages_xanmod_latest.bcachefs (linuxKernel.packages.linux_xanmod_latest.bcachefs, linuxPackages_xanmod_stable.bcachefs)
- linuxPackages_zen.bcachefs (linuxKernel.packages.linux_zen.bcachefs)

---

Error logs: `x86_64-linux`

linuxPackages_lqx.bcachefs
<pre>  CC [M]  src/fs/bcachefs/io_read.o
  CC [M]  src/fs/bcachefs/io_misc.o
  CC [M]  src/fs/bcachefs/io_write.o
  CC [M]  src/fs/bcachefs/journal.o
src/fs/bcachefs/io_write.c: In function &#x27;__wp_update_state&#x27;:
src/fs/bcachefs/io_write.c:653:32: error: &#x27;struct task_struct&#x27; has no member named &#x27;se&#x27;
  653 |                 u64 runtime = p-&gt;se.sum_exec_runtime +
      |                                ^~
src/fs/bcachefs/io_write.c:654:33: error: &#x27;struct task_struct&#x27; has no member named &#x27;se&#x27;
  654 |                         (now - p-&gt;se.exec_start);
      |                                 ^~
make[5]: *** [/nix/store/h9xc6fvrqbp3n2wy8m7g4pzyv2r5zz5m-linux-lqx-6.16.7-dev/lib/modules/6.16.7-lqx1/source/scripts/Makefile.build:287: src/fs/bcachefs/io_write.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/h9xc6fvrqbp3n2wy8m7g4pzyv2r5zz5m-linux-lqx-6.16.7-dev/lib/modules/6.16.7-lqx1/source/scripts/Makefile.build:555: src/fs/bcachefs] Error 2
make[3]: *** [/nix/store/h9xc6fvrqbp3n2wy8m7g4pzyv2r5zz5m-linux-lqx-6.16.7-dev/lib/modules/6.16.7-lqx1/source/Makefile:2001: .] Error 2
make[2]: *** [/nix/store/h9xc6fvrqbp3n2wy8m7g4pzyv2r5zz5m-linux-lqx-6.16.7-dev/lib/modules/6.16.7-lqx1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/bcachefs-tools-1.31.2-dkms&#x27;
make[1]: *** [/nix/store/h9xc6fvrqbp3n2wy8m7g4pzyv2r5zz5m-linux-lqx-6.16.7-dev/lib/modules/6.16.7-lqx1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/h9xc6fvrqbp3n2wy8m7g4pzyv2r5zz5m-linux-lqx-6.16.7-dev/lib/modules/6.16.7-lqx1/build&#x27;
make: *** [Makefile:8: default] Error 2</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- bcachefs-tools
- bcachefs-tools.dkms
- linuxPackages_latest.bcachefs (linuxKernel.packages.linux_6_16.bcachefs)
- linuxPackages_latest-libre.bcachefs (linuxKernel.packages.linux_latest_libre.bcachefs)

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
