From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarshal_0_17: fix repo, use finalAttrs, use __structuredAttrs
Date: Thu, 07 May 2026 21:48:10 +0000
Message-ID: <517812.c4401423525@nixpkgs.nixlore.dev>
In-Reply-To: <517812@nixpkgs.nixlore.dev>
References: <517812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517812#issuecomment-4401423525
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517812`
Commit: [`2429c061c8357b7333592ab818f9a24494e876dd`](https://github.com/NixOS/nixpkgs/commit/2429c061c8357b7333592ab818f9a24494e876dd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2429c061c8357b7333592ab818f9a24494e876dd..pull/517812/head))
Merge: [`020e6cb45cd9efe3553b9b4c412ad9e1a876edeb`](https://github.com/NixOS/nixpkgs/commit/020e6cb45cd9efe3553b9b4c412ad9e1a876edeb)

Logs: https://github.com/kybe236/nixpkgs-review-gha/actions/runs/25523315660

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- dashy-ui
- fosrl-pangolin
- nezha
- remarshal_0_17
- remarshal_0_17.dist
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests
- tests.writers.data.yaml

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- dashy-ui
- fosrl-pangolin
- nezha
- remarshal_0_17
- remarshal_0_17.dist
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests
- tests.writers.data.yaml

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- tests.writers.data.yaml

  :white_check_mark: 6 packages built:

- dashy-ui
- nezha
- remarshal_0_17
- remarshal_0_17.dist
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests

---

Error logs: `x86_64-darwin`

tests.writers.data.yaml
<pre>Checking:
data.yaml matches
--- /nix/store/lq22b7vna3cz2lcxycjrcjy2y4cvspz2-data.yaml
+++ /nix/store/02yy1832vr9w0nmgqyb1vp95c9w2zlhy-data.yaml-expected
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 13        	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/02yy1832vr9w0nmgqyb1vp95c9w2zlhy-data.yaml-expected
-: unexpected, at /nix/store/lq22b7vna3cz2lcxycjrcjy2y4cvspz2-data.yaml</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- tests.writers.data.yaml

  :white_check_mark: 6 packages built:

- dashy-ui
- nezha
- remarshal_0_17
- remarshal_0_17.dist
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests

---

Error logs: `aarch64-darwin`

tests.writers.data.yaml
<pre>Checking:
data.yaml matches
--- /nix/store/bsnz2sp7mqp7g46yfgn65ds78sdkgnbr-data.yaml
+++ /nix/store/44klx1fxs45sphj48ji0793xpcmyksss-data.yaml-expected
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 13        	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/44klx1fxs45sphj48ji0793xpcmyksss-data.yaml-expected
-: unexpected, at /nix/store/bsnz2sp7mqp7g46yfgn65ds78sdkgnbr-data.yaml</pre>
