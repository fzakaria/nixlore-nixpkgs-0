From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscan: init at 0.2.0
Date: Sun, 05 Oct 2025 00:01:34 +0000
Message-ID: <447054.c3368613909@nixpkgs.nixlore.dev>
In-Reply-To: <447054@nixpkgs.nixlore.dev>
References: <447054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447054#issuecomment-3368613909
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447054`
Commit: `83bc5c26e3d19be803e6d418c239ee16d19de171`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ghostscan

---

Error logs: `x86_64-linux`

ghostscan
<pre>   Compiling strum_macros v0.24.3
   Compiling num_enum_derive v0.5.11
   Compiling num_enum v0.5.11
error: failed to run custom build command for `ghostscan v0.1.0 (/build/source)`

Caused by:
  process didn&#x27;t exit successfully: `/build/source/target/release/build/ghostscan-eb8b7438d8417610/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=bpf/task_snapshot.bpf.c
  cargo:rerun-if-changed=bpf/hidden_listeners.bpf.c
  cargo:rerun-if-env-changed=BPF_VMLINUX
  cargo:rerun-if-env-changed=BPF_VMLINUX_H
  cargo:rerun-if-env-changed=BPF_TARGET_ARCH
  cargo:rerun-if-env-changed=BPF_CLANG
  cargo:rerun-if-env-changed=CLANG
  cargo:rerun-if-env-changed=BPFTOOL

  --- stderr
  Error: &quot;bpftool failed to dump BTF from /sys/kernel/btf/vmlinux: Error: failed to load BTF from /sys/kernel/btf/vmlinux: No such file or directory&quot;
warning: build failed, waiting for other jobs to finish...</pre>
