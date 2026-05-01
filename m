From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt: use structuredAttrs instead of passAsFile in test
Date: Fri, 01 May 2026 23:32:45 +0000
Message-ID: <515389.c4362142884@nixpkgs.nixlore.dev>
In-Reply-To: <515389@nixpkgs.nixlore.dev>
References: <515389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515389#issuecomment-4362142884
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515389 -p nixfmt-tree.tests -p treefmt.tests`
Commit: [`958259c3fb8c49db32ec3fa2711c06e8dbd57102`](https://github.com/NixOS/nixpkgs/commit/958259c3fb8c49db32ec3fa2711c06e8dbd57102) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/958259c3fb8c49db32ec3fa2711c06e8dbd57102..pull/515389/head))
Merge: [`28f6c8658f7c1847af44ace956fafb0b5065fde5`](https://github.com/NixOS/nixpkgs/commit/28f6c8658f7c1847af44ace956fafb0b5065fde5)

Logs: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/25237552334

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- treefmt.tests.buildConfigExample
- treefmt.tests.buildConfigModules

  :white_check_mark: 3 packages built:

- nixfmt-tree.tests.simple
- treefmt.tests.buildConfigEmpty
- treefmt.tests.runNixfmtExample

---

Error logs: `x86_64-linux`

treefmt.tests.buildConfigExample
<pre>
-[formatter]
 [formatter.nixfmt]
-command = &#x27;nixfmt&#x27;
-includes = [&#x27;*.nix&#x27;]
+command = &quot;nixfmt&quot;
+includes = [&quot;*.nix&quot;]
├── stat {}
│ @@ -1,7 +1,7 @@
│
│ -  Size: 124       	Blocks: 8          IO Block: 4096   regular file
│ +  Size: 112       	Blocks: 8          IO Block: 4096   regular file
│  Device: 0,49	Access: (0444/-r--r--r--)  Uid: (65534/  nobody)   Gid: (65534/ nogroup)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/i3qqvk9l11mhb8yam55lss7fw4v4q45c-expected
-: unexpected, at /nix/store/7fs8x3540q70f9pjcn13wf2c7sy8al86-treefmt.toml</pre>

treefmt.tests.buildConfigModules
<pre>
-[formatter]
 [formatter.nixfmt]
-command = &#x27;nixfmt&#x27;
-includes = [&#x27;*.nix&#x27;]
+command = &quot;nixfmt&quot;
+includes = [&quot;*.nix&quot;]
├── stat {}
│ @@ -1,7 +1,7 @@
│
│ -  Size: 124       	Blocks: 8          IO Block: 4096   regular file
│ +  Size: 112       	Blocks: 8          IO Block: 4096   regular file
│  Device: 0,49	Access: (0444/-r--r--r--)  Uid: (65534/  nobody)   Gid: (65534/ nogroup)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/gam8x1awxq63rm99ylz383cz593p5n6h-expected
-: unexpected, at /nix/store/nyyargizxmmrn82rpq7sg04n0gr8hmxq-treefmt.toml</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- treefmt.tests.buildConfigExample
- treefmt.tests.buildConfigModules

  :white_check_mark: 3 packages built:

- nixfmt-tree.tests.simple
- treefmt.tests.buildConfigEmpty
- treefmt.tests.runNixfmtExample

---

Error logs: `aarch64-linux`

treefmt.tests.buildConfigExample
<pre>
-[formatter]
 [formatter.nixfmt]
-command = &#x27;nixfmt&#x27;
-includes = [&#x27;*.nix&#x27;]
+command = &quot;nixfmt&quot;
+includes = [&quot;*.nix&quot;]
├── stat {}
│ @@ -1,7 +1,7 @@
│
│ -  Size: 124       	Blocks: 8          IO Block: 4096   regular file
│ +  Size: 112       	Blocks: 8          IO Block: 4096   regular file
│  Device: 0,52	Access: (0444/-r--r--r--)  Uid: (65534/  nobody)   Gid: (65534/ nogroup)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/i3qqvk9l11mhb8yam55lss7fw4v4q45c-expected
-: unexpected, at /nix/store/byjqwj4axlhzzl6wdzaxqvz5sm4kg4lq-treefmt.toml</pre>

treefmt.tests.buildConfigModules
<pre>
-[formatter]
 [formatter.nixfmt]
-command = &#x27;nixfmt&#x27;
-includes = [&#x27;*.nix&#x27;]
+command = &quot;nixfmt&quot;
+includes = [&quot;*.nix&quot;]
├── stat {}
│ @@ -1,7 +1,7 @@
│
│ -  Size: 124       	Blocks: 8          IO Block: 4096   regular file
│ +  Size: 112       	Blocks: 8          IO Block: 4096   regular file
│  Device: 0,52	Access: (0444/-r--r--r--)  Uid: (65534/  nobody)   Gid: (65534/ nogroup)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/gam8x1awxq63rm99ylz383cz593p5n6h-expected
-: unexpected, at /nix/store/f8b9l3n1zkm4ghkh03k0xz4vm6rqx4ik-treefmt.toml</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- treefmt.tests.buildConfigEmpty
- treefmt.tests.buildConfigExample
- treefmt.tests.buildConfigModules

  :white_check_mark: 2 packages built:

- nixfmt-tree.tests.simple
- treefmt.tests.runNixfmtExample

---

Error logs: `aarch64-darwin`

treefmt.tests.buildConfigEmpty
<pre>Checking:
`buildConfig { }` builds an empty config file
--- /nix/store/ab2p7cgvcdbxmhgfsrhn2nnplipqqz5g-treefmt.toml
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
-: unexpected, at /nix/store/ab2p7cgvcdbxmhgfsrhn2nnplipqqz5g-treefmt.toml</pre>

treefmt.tests.buildConfigExample
<pre>-[formatter]
 [formatter.nixfmt]
-command = &#x27;nixfmt&#x27;
-includes = [&#x27;*.nix&#x27;]
+command = &quot;nixfmt&quot;
+includes = [&quot;*.nix&quot;]
├── stat {}
│ @@ -1,7 +1,7 @@
│
│ -  Size: 124       	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +  Size: 112       	Blocks: 8          IO Block: 4096   regular file
│ +Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/i3qqvk9l11mhb8yam55lss7fw4v4q45c-expected
-: unexpected, at /nix/store/scahk8yj03qphx87g7hdalpdynafahpx-treefmt.toml</pre>

treefmt.tests.buildConfigModules
<pre>-[formatter]
 [formatter.nixfmt]
-command = &#x27;nixfmt&#x27;
-includes = [&#x27;*.nix&#x27;]
+command = &quot;nixfmt&quot;
+includes = [&quot;*.nix&quot;]
├── stat {}
│ @@ -1,7 +1,7 @@
│
│ -  Size: 124       	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +  Size: 112       	Blocks: 8          IO Block: 4096   regular file
│ +Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/gam8x1awxq63rm99ylz383cz593p5n6h-expected
-: unexpected, at /nix/store/4j4hdm3755pdd0yr1j18zm8wy0hp28ma-treefmt.toml</pre>
