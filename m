From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] vscode: 1.149.0 -> 1.150.0
Date: Wed, 09 Dec 2026 23:42:28 +0000
Message-ID: <599805.c7569601399@nixpkgs.nixlore.dev>
In-Reply-To: <599805@nixpkgs.nixlore.dev>
References: <599805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599805#issuecomment-7569601399
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599805 --tests`
Commit: `8aff1e5b2455484d8441ab7dc887d6bf7c16f3c9`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- vscode.tests.vscode-remote-ssh

  ✅ 3 packages built:

- vscode
- vscode-fhs
- vscode-with-extensions

---
### `aarch64-linux`

  ✅ 3 packages built:

- vscode
- vscode-fhs
- vscode-with-extensions

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- vscode-with-extensions

  ✅ 1 package built:

- vscode

---

vscode-with-extensions
<pre>https://cache.nixos.org/ib8akjd4a4crblhyzwwd8nmglk0nhvqh.narinfo
https://nix-community.cachix.org/ib8akjd4a4crblhyzwwd8nmglk0nhvqh.narinfo
https://temp-cache.nix-community.org/ib8akjd4a4crblhyzwwd8nmglk0nhvqh.narinfo

Builder called die: Cannot wrap &#x27;/nix/store/k485gdysqlyadyjy5j5zhppirhmxp6jg-vscode-1.150.0/Applications/Visual Studio Code.app/Contents/MacOS/Electron&#x27; because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/czn3qp9rdq26n7sr3dy79dfwgz4fz2xk-make-shell-wrapper-hook/nix-support/setup-hook
46 makeShellWrapper /nix/store/czn3qp9rdq26n7sr3dy79dfwgz4fz2xk-make-shell-wrapper-hook/nix-support/setup-hook
39 makeWrapper /nix/store/czn3qp9rdq26n7sr3dy79dfwgz4fz2xk-make-shell-wrapper-hook/nix-support/setup-hook
10 source /nix/var/nix/builds/nix-24378-1271689298/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90
1813 genericBuild /nix/store/r4w56qc4ha9jf0yi5gfdiwb51fzfyx45-stdenv-darwin/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>
