From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fireminipro: init at v0.0.7
Date: Wed, 15 Oct 2025 20:58:13 +0000
Message-ID: <452097.c3408253408@nixpkgs.nixlore.dev>
In-Reply-To: <452097@nixpkgs.nixlore.dev>
References: <452097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452097#issuecomment-3408253408
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452097`
Commit: [`7b76b717507c4aaf7a4418c94dd5f4e29f1f9b36`](https://github.com/NixOS/nixpkgs/commit/7b76b717507c4aaf7a4418c94dd5f4e29f1f9b36) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b76b717507c4aaf7a4418c94dd5f4e29f1f9b36..pull/452097/head))
Merge: [`5af30633d1b075aaa54d6372452f9052313c97e2`](https://github.com/NixOS/nixpkgs/commit/5af30633d1b075aaa54d6372452f9052313c97e2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18541748663

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452097-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zrzhdwypmlq9bci4sblsqdfskipzrsgh-fireminipro-0.0.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452097-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i7k596k3z3v05pws5ky2ylzfmvhfrrd0-fireminipro-0.0.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fireminipro

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fireminipro

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- fireminipro

---

Error logs: `x86_64-darwin`

fireminipro
<pre>  sha256sum &lt;file&gt;...       - create SHA256 checksum of files
  sha384sum &lt;file&gt;...       - create SHA384 checksum of files
  sha512sum &lt;file&gt;...       - create SHA512 checksum of files
  remove [-f] &lt;file&gt;...     - remove the file(s), use -f to force it (deprecated: use rm instead)
  remove_directory &lt;dir&gt;... - remove directories and their contents (deprecated: use rm instead)
  rename oldname newname    - rename a file or directory (on one volume)
  rm [-rRf] [--] &lt;file/dir&gt;... - remove files or directories, use -f to force it, r or R to remove directories and their contents recursively
  sleep &lt;number&gt;...         - sleep for given number of seconds
  tar [cxt][vf][zjJ] file.tar [file/dir1 file/dir2 ...]
                            - create or extract a tar or zip archive
  time command [args...]    - run command and display elapsed time
  touch &lt;file&gt;...           - touch a &lt;file&gt;.
  touch_nocreate &lt;file&gt;...  - touch a &lt;file&gt; but do not create it.
  create_symlink old new    - create a symbolic link new -&gt; old
  create_hardlink old new   - create a hard link new -&gt; old
  true                      - do nothing with an exit code of 0
  false                     - do nothing with an exit code of 1

sh: line 1:  true: command not found
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- fireminipro

---

Error logs: `aarch64-darwin`

fireminipro
<pre>  sha256sum &lt;file&gt;...       - create SHA256 checksum of files
  sha384sum &lt;file&gt;...       - create SHA384 checksum of files
  sha512sum &lt;file&gt;...       - create SHA512 checksum of files
  remove [-f] &lt;file&gt;...     - remove the file(s), use -f to force it (deprecated: use rm instead)
  remove_directory &lt;dir&gt;... - remove directories and their contents (deprecated: use rm instead)
  rename oldname newname    - rename a file or directory (on one volume)
  rm [-rRf] [--] &lt;file/dir&gt;... - remove files or directories, use -f to force it, r or R to remove directories and their contents recursively
  sleep &lt;number&gt;...         - sleep for given number of seconds
  tar [cxt][vf][zjJ] file.tar [file/dir1 file/dir2 ...]
                            - create or extract a tar or zip archive
  time command [args...]    - run command and display elapsed time
  touch &lt;file&gt;...           - touch a &lt;file&gt;.
  touch_nocreate &lt;file&gt;...  - touch a &lt;file&gt; but do not create it.
  create_symlink old new    - create a symbolic link new -&gt; old
  create_hardlink old new   - create a hard link new -&gt; old
  true                      - do nothing with an exit code of 0
  false                     - do nothing with an exit code of 1

sh: line 1:  true: command not found
ninja: build stopped: subcommand failed.</pre>
