From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] singularity: 4.4.1 -> 4.4.2
Date: Fri, 05 Jun 2026 22:33:53 +0000
Message-ID: <528612.c4636100264@nixpkgs.nixlore.dev>
In-Reply-To: <528612@nixpkgs.nixlore.dev>
References: <528612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528612#issuecomment-4636100264
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528612 --package apptainer --package singularity.tests --package singularity --package apptainer.tests`
Commit: `d9cd89e99138ec1af88f8c9733f7b3f370bd822e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- singularity.tests.image-hello-cowsay

  :white_check_mark: 3 packages built:

- apptainer
- apptainer.tests.image-hello-cowsay
- singularity

---
### `aarch64-linux`

  :x: 1 package failed to build:

- singularity.tests.image-hello-cowsay

  :white_check_mark: 3 packages built:

- apptainer
- apptainer.tests.image-hello-cowsay
- singularity

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- apptainer
- apptainer.tests.image-hello-cowsay
- singularity
- singularity.tests.image-hello-cowsay

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- apptainer
- apptainer.tests.image-hello-cowsay
- singularity
- singularity.tests.image-hello-cowsay

---

singularity.tests.image-hello-cowsay
<pre>[    3.898701]  __x64_sys_exit_group+0x18/0x20
[    3.899313]  x64_sys_call+0x14fa/0x1500
[    3.899867]  do_syscall_64+0xd6/0x7c0
[    3.900425]  ? srso_alias_return_thunk+0x5/0xfbef5
[    3.901101]  ? srso_alias_return_thunk+0x5/0xfbef5
[    3.901949]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[    3.902864] RIP: 0033:0x7fcb0acee198
[    3.903518] Code: ff 64 89 02 eb b4 e8 97 4e 04 00 0f 1f 80 00 00 00 00 f3 0f 1e fa 48 8b 35 55 dc 10 00 eb 04 0f 1f 00 f4 b8 e7 00 00 00 0f 05 &lt;48&gt; 3d 00 f0 ff ff 76 f0 f7 d8 64 89 06 eb e9 66 0f 1f 84 00 00 00
[    3.906487] RSP: 002b:00007fff66182198 EFLAGS: 00000246 ORIG_RAX: 00000000000000e7
[    3.907574] RAX: ffffffffffffffda RBX: 00007fcb0adfdfc8 RCX: 00007fcb0acee198
[    3.908595] RDX: 0000000000000000 RSI: ffffffffffffffa0 RDI: 00000000000000ff
[    3.909601] RBP: 00007fff661821f0 R08: 0000000000000000 R09: 0000000000000000
[    3.910609] R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000001
[    3.911617] R13: 00000000000000ff R14: 00007fcb0adfc680 R15: 00007fcb0adfdfe0
[    3.912625]  &lt;/TASK&gt;
[    3.913119] Kernel Offset: 0xea00000 from 0xffffffff81000000 (relocation range: 0xffffffff80000000-0xffffffffbfffffff)
[    3.914614] Rebooting in 1 seconds..
[2026-06-05T22:33:45Z INFO  virtiofsd] Client disconnected, shutting down
[2026-06-05T22:33:45Z INFO  virtiofsd] Client disconnected, shutting down
Virtual machine didn&#x27;t produce an exit code.</pre>

---

singularity.tests.image-hello-cowsay
<pre>

[2026-06-05T22:33:51Z INFO  virtiofsd] Client disconnected, shutting down
[2026-06-05T22:33:51Z INFO  virtiofsd] Client disconnected, shutting down
Virtual machine didn&#x27;t produce an exit code.</pre>
