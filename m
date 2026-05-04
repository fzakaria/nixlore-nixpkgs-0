From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fence: remove development only tool from bin
Date: Mon, 04 May 2026 13:44:46 +0000
Message-ID: <516377.c4371552324@nixpkgs.nixlore.dev>
In-Reply-To: <516377@nixpkgs.nixlore.dev>
References: <516377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516377#issuecomment-4371552324
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516377`
Commit: [`3286003748177d8842311a6f555aeeab863eeb9d`](https://github.com/NixOS/nixpkgs/commit/3286003748177d8842311a6f555aeeab863eeb9d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3286003748177d8842311a6f555aeeab863eeb9d..pull/516377/head))
Merge: [`6971dd986743b7419eda368f61f2965f123a50a7`](https://github.com/NixOS/nixpkgs/commit/6971dd986743b7419eda368f61f2965f123a50a7)

Logs: https://github.com/dwt/nixpkgs-review-gha/actions/runs/25322235311

---
### `x86_64-linux`

  :x: 1 package failed to build:

- fence

---

Error logs: `x86_64-linux`

fence
<pre>        stderr: bwrap: setting up uid map: Permission denied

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
[fence:linux] runtime exec deny warning for /nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/coreutils (requested: chroot): shared binary also implements critical commands [cat head tail +30 more detected aliases, use --debug for expanded details], which will be collaterally blocked. To skip runtime blocking of &quot;chroot&quot; and silence this warning, add it to &quot;acceptSharedBinaryCannotRuntimeDeny&quot; in your command config.
[fence:linux] runtime exec deny warning for /nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/coreutils (requested: chroot): shared binary also implements critical commands [cat head tail +30 more detected aliases, use --debug for expanded details], which will be collaterally blocked. To skip runtime blocking of &quot;chroot&quot; and silence this warning, add it to &quot;acceptSharedBinaryCannotRuntimeDeny&quot; in your command config.
[fence:macos] runtime exec deny warning for /nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/coreutils (requested: chroot): shared binary also implements critical commands [cat head tail +30 more detected aliases, use --debug for expanded details], which will be collaterally blocked. To skip runtime blocking of &quot;chroot&quot; and silence this warning, add it to &quot;acceptSharedBinaryCannotRuntimeDeny&quot; in your command config.
[fence:macos] ExposeHostPath: skipping &quot;/build/TestWrapCommandMacOS_ExposedHostPathsSkipsMissing2459932270/001/does-not-exist.yml&quot; (does not exist on host at sandbox-launch time)
[fence:macos] runtime exec deny warning for /nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/coreutils (requested: chroot): shared binary also implements critical commands [cat head tail +30 more detected aliases, use --debug for expanded details], which will be collaterally blocked. To skip runtime blocking of &quot;chroot&quot; and silence this warning, add it to &quot;acceptSharedBinaryCannotRuntimeDeny&quot; in your command config.
FAIL
FAIL	github.com/Use-Tusk/fence/internal/sandbox	3.145s
FAIL</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- fence

---

Error logs: `aarch64-linux`

fence
<pre>        stderr: bwrap: setting up uid map: Permission denied

        error: exit status 1
    integration_test.go:540: expected &quot;&quot; to contain &quot;FENCE_SANDBOX=1&quot;
[fence:linux] runtime exec deny warning for /nix/store/xs45f7342j015kywha1dc0asbvvw1xfw-coreutils-9.10/bin/coreutils (requested: chroot): shared binary also implements critical commands [cat head tail +30 more detected aliases, use --debug for expanded details], which will be collaterally blocked. To skip runtime blocking of &quot;chroot&quot; and silence this warning, add it to &quot;acceptSharedBinaryCannotRuntimeDeny&quot; in your command config.
[fence:linux] runtime exec deny warning for /nix/store/xs45f7342j015kywha1dc0asbvvw1xfw-coreutils-9.10/bin/coreutils (requested: chroot): shared binary also implements critical commands [cat head tail +30 more detected aliases, use --debug for expanded details], which will be collaterally blocked. To skip runtime blocking of &quot;chroot&quot; and silence this warning, add it to &quot;acceptSharedBinaryCannotRuntimeDeny&quot; in your command config.
[fence:linux] runtime exec deny warning for /nix/store/xs45f7342j015kywha1dc0asbvvw1xfw-coreutils-9.10/bin/coreutils (requested: chroot): shared binary also implements critical commands [cat head tail +30 more detected aliases, use --debug for expanded details], which will be collaterally blocked. To skip runtime blocking of &quot;chroot&quot; and silence this warning, add it to &quot;acceptSharedBinaryCannotRuntimeDeny&quot; in your command config.
[fence:linux] runtime exec deny warning for /nix/store/xs45f7342j015kywha1dc0asbvvw1xfw-coreutils-9.10/bin/coreutils (requested: chroot): shared binary also implements critical commands [cat head tail +30 more detected aliases, use --debug for expanded details], which will be collaterally blocked. To skip runtime blocking of &quot;chroot&quot; and silence this warning, add it to &quot;acceptSharedBinaryCannotRuntimeDeny&quot; in your command config.
[fence:linux] runtime exec deny warning for /nix/store/xs45f7342j015kywha1dc0asbvvw1xfw-coreutils-9.10/bin/coreutils (requested: chroot): shared binary also implements critical commands [cat head tail +30 more detected aliases, use --debug for expanded details], which will be collaterally blocked. To skip runtime blocking of &quot;chroot&quot; and silence this warning, add it to &quot;acceptSharedBinaryCannotRuntimeDeny&quot; in your command config.
[fence:linux] runtime exec deny warning for /nix/store/xs45f7342j015kywha1dc0asbvvw1xfw-coreutils-9.10/bin/coreutils (requested: chroot): shared binary also implements critical commands [cat head tail +30 more detected aliases, use --debug for expanded details], which will be collaterally blocked. To skip runtime blocking of &quot;chroot&quot; and silence this warning, add it to &quot;acceptSharedBinaryCannotRuntimeDeny&quot; in your command config.
[fence:linux] runtime exec deny warning for /nix/store/xs45f7342j015kywha1dc0asbvvw1xfw-coreutils-9.10/bin/coreutils (requested: chroot): shared binary also implements critical commands [cat head tail +30 more detected aliases, use --debug for expanded details], which will be collaterally blocked. To skip runtime blocking of &quot;chroot&quot; and silence this warning, add it to &quot;acceptSharedBinaryCannotRuntimeDeny&quot; in your command config.
[fence:linux] runtime exec deny warning for /nix/store/xs45f7342j015kywha1dc0asbvvw1xfw-coreutils-9.10/bin/coreutils (requested: chroot): shared binary also implements critical commands [cat head tail +30 more detected aliases, use --debug for expanded details], which will be collaterally blocked. To skip runtime blocking of &quot;chroot&quot; and silence this warning, add it to &quot;acceptSharedBinaryCannotRuntimeDeny&quot; in your command config.
[fence:linux] runtime exec deny warning for /nix/store/xs45f7342j015kywha1dc0asbvvw1xfw-coreutils-9.10/bin/coreutils (requested: chroot): shared binary also implements critical commands [cat head tail +30 more detected aliases, use --debug for expanded details], which will be collaterally blocked. To skip runtime blocking of &quot;chroot&quot; and silence this warning, add it to &quot;acceptSharedBinaryCannotRuntimeDeny&quot; in your command config.
[fence:linux] runtime exec deny warning for /nix/store/xs45f7342j015kywha1dc0asbvvw1xfw-coreutils-9.10/bin/coreutils (requested: chroot): shared binary also implements critical commands [cat head tail +30 more detected aliases, use --debug for expanded details], which will be collaterally blocked. To skip runtime blocking of &quot;chroot&quot; and silence this warning, add it to &quot;acceptSharedBinaryCannotRuntimeDeny&quot; in your command config.
[fence:macos] runtime exec deny warning for /nix/store/xs45f7342j015kywha1dc0asbvvw1xfw-coreutils-9.10/bin/coreutils (requested: chroot): shared binary also implements critical commands [cat head tail +30 more detected aliases, use --debug for expanded details], which will be collaterally blocked. To skip runtime blocking of &quot;chroot&quot; and silence this warning, add it to &quot;acceptSharedBinaryCannotRuntimeDeny&quot; in your command config.
[fence:macos] ExposeHostPath: skipping &quot;/build/TestWrapCommandMacOS_ExposedHostPathsSkipsMissing4232070322/001/does-not-exist.yml&quot; (does not exist on host at sandbox-launch time)
[fence:macos] runtime exec deny warning for /nix/store/xs45f7342j015kywha1dc0asbvvw1xfw-coreutils-9.10/bin/coreutils (requested: chroot): shared binary also implements critical commands [cat head tail +30 more detected aliases, use --debug for expanded details], which will be collaterally blocked. To skip runtime blocking of &quot;chroot&quot; and silence this warning, add it to &quot;acceptSharedBinaryCannotRuntimeDeny&quot; in your command config.
FAIL
FAIL	github.com/Use-Tusk/fence/internal/sandbox	3.007s
FAIL</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- fence

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- fence
