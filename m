From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs-lib/formats: reimplement toml.generate with Rust
Date: Fri, 29 May 2026 21:16:19 +0000
Message-ID: <513796.c4579949710@nixpkgs.nixlore.dev>
In-Reply-To: <513796@nixpkgs.nixlore.dev>
References: <513796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513796#issuecomment-4579949710
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command:
```shell
nixpkgs-review pr 513796 \
    -P kanidmWithSecretProvisioning_1_10 \
    -P kanidmWithSecretProvisioning_1_8 \
    -P kanidmWithSecretProvisioning_1_9 \
    -P kanidm_1_10 \
    -P kanidm_1_8 \
    -P kanidm_1_9 \
    -P nixos-install-tools
```
Commit: [`c4c771718410c1449becf7d62b9442bd2e0951a0`](https://github.com/NixOS/nixpkgs/commit/c4c771718410c1449becf7d62b9442bd2e0951a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c4c771718410c1449becf7d62b9442bd2e0951a0..pull/513796/head))
Merge: [`e98ad70094374624f538820c22ead4bdb4722963`](https://github.com/NixOS/nixpkgs/commit/e98ad70094374624f538820c22ead4bdb4722963)

Logs: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/26662445208

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 8 packages built:

- nixfmt-tree
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests
- tests.testers.lycheeLinkCheck.fail
- tests.testers.lycheeLinkCheck.fail-emptyDirectory
- tests.testers.lycheeLinkCheck.network
- tests.testers.lycheeLinkCheck.ok
- tests.writers.data.toml

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- tests.testers.lycheeLinkCheck.network

  :white_check_mark: 7 packages built:

- nixfmt-tree
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests
- tests.testers.lycheeLinkCheck.fail
- tests.testers.lycheeLinkCheck.fail-emptyDirectory
- tests.testers.lycheeLinkCheck.ok
- tests.writers.data.toml

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- tests.writers.data.toml

  :white_check_mark: 6 packages built:

- nixfmt-tree
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests
- tests.testers.lycheeLinkCheck.fail
- tests.testers.lycheeLinkCheck.fail-emptyDirectory
- tests.testers.lycheeLinkCheck.ok

---

tests.writers.data.toml
<pre>Checking:
data.toml matches
--- /nix/store/63i03dx8knzrvmkkcm06s9sc6kz6ljr1-data.toml
+++ /nix/store/zd15ql9wczsxdhvslf3b1mbrvkczrmlz-data.toml-expected
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 16        	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/zd15ql9wczsxdhvslf3b1mbrvkczrmlz-data.toml-expected
-: unexpected, at /nix/store/63i03dx8knzrvmkkcm06s9sc6kz6ljr1-data.toml</pre>
