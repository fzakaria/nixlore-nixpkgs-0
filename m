From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] apptainer: 1.4.5 -> 1.5.0
Date: Thu, 07 May 2026 23:35:00 +0000
Message-ID: <517848.c4401930273@nixpkgs.nixlore.dev>
In-Reply-To: <517848@nixpkgs.nixlore.dev>
References: <517848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517848#issuecomment-4401930273
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517848 --package singularity.tests --package apptainer.tests`
Commit: `9eddceac9819fd8dbdbf563c66c09a26b8109a27`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- apptainer.tests.image-hello-cowsay
- singularity.tests.image-hello-cowsay

---
### `aarch64-linux`

  :x: 1 package failed to build:

- singularity.tests.image-hello-cowsay

  :white_check_mark: 1 package built:

- apptainer.tests.image-hello-cowsay

---
### `x86_64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- apptainer.tests.image-hello-cowsay
- singularity.tests.image-hello-cowsay

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- apptainer.tests.image-hello-cowsay
- singularity.tests.image-hello-cowsay

---

Error logs: `x86_64-linux`

apptainer.tests.image-hello-cowsay
<pre>[    2.539914] RDX: 0000000000000000 RSI: ffffffffffffffa0 RDI: 00000000000000ff
[ c e s s2o.r5s4 1o1p2t5i]o nR)
BP: 00007ffec55a54d0 R08: 0000000000000000 R09: 0000000000000000
[    2.542547] R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000001
[

 C2u.r5r4e3n7t0 o8]p Rt1i3: 00000000000000ff R14: 00007fec98dfc680 R15: 00007fec98dfdfe0
o[    2.545109]  &lt;/TASK&gt;
ns:
	-small-readers is set to 4
	-block-readers is set to 4
	-processors is set to 64

FATAL ERROR: Insufficient memory
[    2.547925] Kernel Offset: 0x36a00000 from 0xffffffff81000000 (relocation range: 0xffffffff80000000-0xffffffffbfffffff)
[    2.549632] Rebooting in 1 seconds..
[2026-05-07T23:31:27Z INFO  virtiofsd] Client disconnected, shutting down
[2026-05-07T23:31:27Z INFO  virtiofsd] Client disconnected, shutting down
Virtual machine didn&#x27;t produce an exit code.</pre>
