From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bat-extras: 2024.08.24 -> 2024.08.24-unstable-2025-02-22
Date: Sat, 01 Nov 2025 17:37:40 +0000
Message-ID: <454542.c3476615099@nixpkgs.nixlore.dev>
In-Reply-To: <454542@nixpkgs.nixlore.dev>
References: <454542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454542#issuecomment-3476615099
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454542`
Commit: [`46e297cf987ef4fb1eb3b4eac1f978a4c2b80316`](https://github.com/NixOS/nixpkgs/commit/46e297cf987ef4fb1eb3b4eac1f978a4c2b80316) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/46e297cf987ef4fb1eb3b4eac1f978a4c2b80316..pull/454542/head))
Merge: [`156691fb2670f9038e9a7f37bea9a4c88e3a269b`](https://github.com/NixOS/nixpkgs/commit/156691fb2670f9038e9a7f37bea9a4c88e3a269b)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/19000189198

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- bat-extras.batwatch

  :white_check_mark: 6 packages built:

- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.core
- bat-extras.prettybat

---

Error logs: `x86_64-darwin`

bat-extras.batwatch
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
patching script interpreter paths in bin/batwatch
bin/batwatch: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/r48xc0431lrq2xaxnwq6f0iwd88373cy-bash-5.3p3/bin/bash&quot;
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
--------------------------------------------------------------------------------
| Test Suite: batwatch                                                         |
--------------------------------------------------------------------------------
[PASS] displayed            :: 3313 ms
[FAIL] help                 :: Exited with code 141.
 .... STDOUT:
 .... |    1 Usage: batwatch --file [--watcher entr|poll][--[no-]clear] &lt;file&gt; [
 .... |      &lt;file&gt; ...]
 .... |    2        batwatch --command [-n&lt;interval&gt;] &lt;command&gt; [&lt;arg&gt; ...]
[PASS] version              :: 1505 ms

Totals:
    PASS: 2 / 3
    FAIL: 1 / 3</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat
