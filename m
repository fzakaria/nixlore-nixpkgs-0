From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt: 2.4.0 -> 2.4.1
Date: Fri, 27 Feb 2026 10:41:21 +0000
Message-ID: <494652.c3972141352@nixpkgs.nixlore.dev>
In-Reply-To: <494652@nixpkgs.nixlore.dev>
References: <494652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494652#issuecomment-3972141352
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494652 -a nixfmt-tree.tests -a treefmt.tests`
Commit: [`4c97121b22ce886698f983faaf5c543710f49853`](https://github.com/NixOS/nixpkgs/commit/4c97121b22ce886698f983faaf5c543710f49853) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4c97121b22ce886698f983faaf5c543710f49853..pull/494652/head))
Merge: [`372ea2a83732ff30fd7b16b7c397e9241f2be4fe`](https://github.com/NixOS/nixpkgs/commit/372ea2a83732ff30fd7b16b7c397e9241f2be4fe)

Logs: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/22482667540

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- nixfmt-tree
- nixfmt-tree.tests.simple
- treefmt
- treefmt.tests.buildConfigEmpty
- treefmt.tests.buildConfigExample
- treefmt.tests.buildConfigModules
- treefmt.tests.runNixfmtExample

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- nixfmt-tree
- nixfmt-tree.tests.simple
- treefmt
- treefmt.tests.buildConfigEmpty
- treefmt.tests.buildConfigExample
- treefmt.tests.buildConfigModules
- treefmt.tests.runNixfmtExample

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- treefmt.tests.buildConfigEmpty
- treefmt.tests.buildConfigExample
- treefmt.tests.buildConfigModules

  :white_check_mark: 4 packages built:

- nixfmt-tree
- nixfmt-tree.tests.simple
- treefmt
- treefmt.tests.runNixfmtExample

---

Error logs: `x86_64-darwin`

treefmt.tests.buildConfigEmpty
<pre>Checking:
`buildConfig { }` builds an empty config file
--- /nix/store/2xbfhwnr98lzirw00hjiga8hchjbd03n-treefmt.toml
+++ /nix/store/gw7wv661ajn9vah94lc53ci2qgyr65pm-expected
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 0         	Blocks: 0          IO Block: 4096   regular empty file
│ -Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/gw7wv661ajn9vah94lc53ci2qgyr65pm-expected
-: unexpected, at /nix/store/2xbfhwnr98lzirw00hjiga8hchjbd03n-treefmt.toml</pre>

treefmt.tests.buildConfigExample
<pre>Checking:
`buildConfig` builds the example config
--- /nix/store/yqgvjsi9bdz54ksv1rc7k3xrhh0hmpyj-treefmt.toml
+++ /nix/store/i3qqvk9l11mhb8yam55lss7fw4v4q45c-expected
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 112       	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/i3qqvk9l11mhb8yam55lss7fw4v4q45c-expected
-: unexpected, at /nix/store/yqgvjsi9bdz54ksv1rc7k3xrhh0hmpyj-treefmt.toml</pre>

treefmt.tests.buildConfigModules
<pre>Checking:
`buildConfig` evaluates modules to build a config
--- /nix/store/iygr87l4540rbhfxlgzsd38kcg9ikzfs-treefmt.toml
+++ /nix/store/gam8x1awxq63rm99ylz383cz593p5n6h-expected
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 112       	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/gam8x1awxq63rm99ylz383cz593p5n6h-expected
-: unexpected, at /nix/store/iygr87l4540rbhfxlgzsd38kcg9ikzfs-treefmt.toml</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- treefmt.tests.buildConfigEmpty
- treefmt.tests.buildConfigExample
- treefmt.tests.buildConfigModules

  :white_check_mark: 4 packages built:

- nixfmt-tree
- nixfmt-tree.tests.simple
- treefmt
- treefmt.tests.runNixfmtExample

---

Error logs: `aarch64-darwin`

treefmt.tests.buildConfigEmpty
<pre>Checking:
`buildConfig { }` builds an empty config file
--- /nix/store/kyjb9z4d012rmmw5l5hdclqbjaj0d66g-treefmt.toml
+++ /nix/store/gw7wv661ajn9vah94lc53ci2qgyr65pm-expected
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 0         	Blocks: 0          IO Block: 4096   regular empty file
│ -Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/gw7wv661ajn9vah94lc53ci2qgyr65pm-expected
-: unexpected, at /nix/store/kyjb9z4d012rmmw5l5hdclqbjaj0d66g-treefmt.toml</pre>

treefmt.tests.buildConfigExample
<pre>Checking:
`buildConfig` builds the example config
--- /nix/store/v8dnidj3iprg4fd4hi5whkpf689hif94-treefmt.toml
+++ /nix/store/i3qqvk9l11mhb8yam55lss7fw4v4q45c-expected
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 112       	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/i3qqvk9l11mhb8yam55lss7fw4v4q45c-expected
-: unexpected, at /nix/store/v8dnidj3iprg4fd4hi5whkpf689hif94-treefmt.toml</pre>

treefmt.tests.buildConfigModules
<pre>Checking:
`buildConfig` evaluates modules to build a config
--- /nix/store/4amrc98yzxp37c5nandz408qm1kv91rq-treefmt.toml
+++ /nix/store/gam8x1awxq63rm99ylz383cz593p5n6h-expected
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 112       	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/gam8x1awxq63rm99ylz383cz593p5n6h-expected
-: unexpected, at /nix/store/4amrc98yzxp37c5nandz408qm1kv91rq-treefmt.toml</pre>
