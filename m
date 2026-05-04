From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fence: remove development only tool from bin
Date: Mon, 04 May 2026 08:43:10 +0000
Message-ID: <516377.c4369462882@nixpkgs.nixlore.dev>
In-Reply-To: <516377@nixpkgs.nixlore.dev>
References: <516377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516377#issuecomment-4369462882
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 516377`
Commit: `785969744e16db18a6f49ab2572ee10b900a842c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- fence

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fence

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- fence

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- fence

---

Error logs: `x86_64-linux`

fence
<pre>--- FAIL: TestIntegration_EnvWorks (0.14s)
    integration_test.go:539: sandbox initialization failed: exit status 1
    integration_test.go:539: expected command to succeed, but it failed with exit code 1
        stdout:
        stderr: bwrap: Unable to set up system call filtering as requested: prctl(PR_SET_SECCOMP) reported EINVAL. (Hint: this requires a kernel configbwrap: ured with CONFIG_SECCOMP and CONFIG_SECCOMP_FILTER.)
        Unable to set up system call filtering as requested: prctl(PR_SET_SECCOMP) reported EINVAL. (Hint: this requires a kernel configured with CONFIG_SECCOMP and CONFIG_SECCOMP_FILTER.)

        error: exit status 1
    integration_test.go:540: expected &quot;&quot; to contain &quot;FENCE_SANDBOX=1&quot;
[fence:linux] runtime exec deny warning for /nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/coreutils (requested: chroot): shared binary also implements critical commands [cat head tail +30 more detected aliases, use --debug for expanded details], which will be collaterally blocked. To skip runtime blocking of &quot;chroot&quot; and silence this warning, add it to &quot;acceptSharedBinaryCannotRuntimeDeny&quot; in your command config.
[fence:linux] runtime exec deny warning for /nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/coreutils (requested: chroot): shared binary also implements critical commands [cat head tail +30 more detected aliases, use --debug for expanded details], which will be collaterally blocked. To skip runtime blocking of &quot;chroot&quot; and silence this warning, add it to &quot;acceptSharedBinaryCannotRuntimeDeny&quot; in your command config.
[fence:linux] runtime exec deny warning for /nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/coreutils (requested: chroot): shared binary also implements critical commands [cat head tail +30 more detected aliases, use --debug for expanded details], which will be collaterally blocked. To skip runtime blocking of &quot;chroot&quot; and silence this warning, add it to &quot;acceptSharedBinaryCannotRuntimeDeny&quot; in your command config.
[fence:linux] runtime exec deny warning for /nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/coreutils (requested: chroot): shared binary also implements critical commands [cat head tail +30 more detected aliases, use --debug for expanded details], which will be collaterally blocked. To skip runtime blocking of &quot;chroot&quot; and silence this warning, add it to &quot;acceptSharedBinaryCannotRuntimeDeny&quot; in your command config.
[fence:linux] runtime exec deny warning for /nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/coreutils (requested: chroot): shared binary also implements critical commands [cat head tail +30 more detected aliases, use --debug for expanded details], which will be collaterally blocked. To skip runtime blocking of &quot;chroot&quot; and silence this warning, add it to &quot;acceptSharedBinaryCannotRuntimeDeny&quot; in your command config.
[fence:linux] runtime exec deny warning for /nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/coreutils (requested: chroot): shared binary also implements critical commands [cat head tail +30 more detected aliases, use --debug for expanded details], which will be collaterally blocked. To skip runtime blocking of &quot;chroot&quot; and silence this warning, add it to &quot;acceptSharedBinaryCannotRuntimeDeny&quot; in your command config.
[fence:linux] runtime exec deny warning for /nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/coreutils (requested: chroot): shared binary also implements critical commands [cat head tail +30 more detected aliases, use --debug for expanded details], which will be collaterally blocked. To skip runtime blocking of &quot;chroot&quot; and silence this warning, add it to &quot;acceptSharedBinaryCannotRuntimeDeny&quot; in your command config.
[fence:linux] runtime exec deny warning for /nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/coreutils (requested: chroot): shared binary also implements critical commands [cat head tail +30 more detected aliases, use --debug for expanded details], which will be collaterally blocked. To skip runtime blocking of &quot;chroot&quot; and silence this warning, add it to &quot;acceptSharedBinaryCannotRuntimeDeny&quot; in your command config.
FAIL
FAIL	github.com/Use-Tusk/fence/internal/sandbox	4.910s
FAIL</pre>
