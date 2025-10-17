From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keymap-drawer: init tests
Date: Fri, 17 Oct 2025 14:59:25 +0000
Message-ID: <452948.c3415943376@nixpkgs.nixlore.dev>
In-Reply-To: <452948@nixpkgs.nixlore.dev>
References: <452948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452948#issuecomment-3415943376
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452948 -p keymap-drawer.tests`
Commit: [`0b3b67d79725ebe9f8a8db80ea8a1ee61299c94e`](https://github.com/NixOS/nixpkgs/commit/0b3b67d79725ebe9f8a8db80ea8a1ee61299c94e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0b3b67d79725ebe9f8a8db80ea8a1ee61299c94e..pull/452948/head))
Merge: [`4e59408eba8b5383034745837d2aa3902103139e`](https://github.com/NixOS/nixpkgs/commit/4e59408eba8b5383034745837d2aa3902103139e)

Logs: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/18596169142

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- keymap-drawer.tests.draw
- keymap-drawer.tests.dump-config
- keymap-drawer.tests.parse-zmk

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- keymap-drawer.tests.draw
- keymap-drawer.tests.dump-config
- keymap-drawer.tests.parse-zmk

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- keymap-drawer.tests.draw
- keymap-drawer.tests.parse-zmk

  :white_check_mark: 1 package built:

- keymap-drawer.tests.dump-config

---

Error logs: `x86_64-darwin`

keymap-drawer.tests.parse-zmk
<pre>Checking:
keymap parse --zmk-keymap produces expected YAML
--- /nix/store/bi8v9d6z4q8jv934930hc4mdfw4ighm6-keymap-drawer-parse-grumpybird
+++ /nix/store/r4v65wbxka4sdlyar8jg7nl228042axl-source/img/glove80.yaml
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 12216     	Blocks: 24         IO Block: 4096   regular file
│ -Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/r4v65wbxka4sdlyar8jg7nl228042axl-source/img/glove80.yaml
-: unexpected, at /nix/store/bi8v9d6z4q8jv934930hc4mdfw4ighm6-keymap-drawer-parse-grumpybird</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- keymap-drawer.tests.draw
- keymap-drawer.tests.parse-zmk

  :white_check_mark: 1 package built:

- keymap-drawer.tests.dump-config

---

Error logs: `aarch64-darwin`

keymap-drawer.tests.parse-zmk
<pre>Checking:
keymap parse --zmk-keymap produces expected YAML
--- /nix/store/0wn93mzby54ykws2ymzi8qirbiia3vm0-keymap-drawer-parse-grumpybird
+++ /nix/store/r4v65wbxka4sdlyar8jg7nl228042axl-source/img/glove80.yaml
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 12216     	Blocks: 24         IO Block: 4096   regular file
│ -Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/r4v65wbxka4sdlyar8jg7nl228042axl-source/img/glove80.yaml
-: unexpected, at /nix/store/0wn93mzby54ykws2ymzi8qirbiia3vm0-keymap-drawer-parse-grumpybird</pre>
