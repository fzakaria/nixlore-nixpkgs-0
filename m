From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.11] bcachefs-tools: 1.31.7 -> 1.31.11
Date: Tue, 21 Oct 2025 15:19:47 +0000
Message-ID: <454223.c3427226826@nixpkgs.nixlore.dev>
In-Reply-To: <454223@nixpkgs.nixlore.dev>
References: <454223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454223#issuecomment-3427226826
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454223`

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/18687699798

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- linuxPackages_latest-libre.bcachefs (linuxKernel.packages.linux_latest_libre.bcachefs)
- linuxPackages_lqx.bcachefs (linuxKernel.packages.linux_lqx.bcachefs)

  :white_check_mark: 6 packages built:

- bcachefs-tools
- bcachefs-tools.dkms
- linuxKernel.packages.linux_6_16.bcachefs
- linuxPackages_latest.bcachefs (linuxKernel.packages.linux_6_17.bcachefs)
- linuxPackages_xanmod_latest.bcachefs (linuxKernel.packages.linux_xanmod_latest.bcachefs, linuxPackages_xanmod_stable.bcachefs)
- linuxPackages_zen.bcachefs (linuxKernel.packages.linux_zen.bcachefs)

---

Error logs: `x86_64-linux`

linuxPackages_lqx.bcachefs
<pre>  CC [M]  src/fs/bcachefs/data/reflink.o
  CC [M]  src/fs/bcachefs/data/update.o
  CC [M]  src/fs/bcachefs/data/write.o
  CC [M]  src/fs/bcachefs/debug/async_objs.o
src/fs/bcachefs/data/write.c: In function &#x27;__wp_update_state&#x27;:
src/fs/bcachefs/data/write.c:634:32: error: &#x27;struct task_struct&#x27; has no member named &#x27;se&#x27;
  634 |                 u64 runtime = p-&gt;se.sum_exec_runtime +
      |                                ^~
src/fs/bcachefs/data/write.c:635:33: error: &#x27;struct task_struct&#x27; has no member named &#x27;se&#x27;
  635 |                         (now - p-&gt;se.exec_start);
      |                                 ^~
make[5]: *** [/nix/store/p3x3yrmphrkljpjimjnhiiiylkxiknhz-linux-lqx-6.16.9-dev/lib/modules/6.16.9-lqx1/source/scripts/Makefile.build:287: src/fs/bcachefs/data/write.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/p3x3yrmphrkljpjimjnhiiiylkxiknhz-linux-lqx-6.16.9-dev/lib/modules/6.16.9-lqx1/source/scripts/Makefile.build:555: src/fs/bcachefs] Error 2
make[3]: *** [/nix/store/p3x3yrmphrkljpjimjnhiiiylkxiknhz-linux-lqx-6.16.9-dev/lib/modules/6.16.9-lqx1/source/Makefile:2001: .] Error 2
make[2]: *** [/nix/store/p3x3yrmphrkljpjimjnhiiiylkxiknhz-linux-lqx-6.16.9-dev/lib/modules/6.16.9-lqx1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/bcachefs-tools-1.31.11-dkms&#x27;
make[1]: *** [/nix/store/p3x3yrmphrkljpjimjnhiiiylkxiknhz-linux-lqx-6.16.9-dev/lib/modules/6.16.9-lqx1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/p3x3yrmphrkljpjimjnhiiiylkxiknhz-linux-lqx-6.16.9-dev/lib/modules/6.16.9-lqx1/build&#x27;
make: *** [Makefile:9: default] Error 2</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- linuxPackages_latest-libre.bcachefs (linuxKernel.packages.linux_latest_libre.bcachefs)

  :white_check_mark: 4 packages built:

- bcachefs-tools
- bcachefs-tools.dkms
- linuxKernel.packages.linux_6_16.bcachefs
- linuxPackages_latest.bcachefs (linuxKernel.packages.linux_6_17.bcachefs)
