From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pgpool: 4.6.4 -> 4.7.1
Date: Thu, 29 Jan 2026 00:47:26 +0000
Message-ID: <484902.c3814707585@nixpkgs.nixlore.dev>
In-Reply-To: <484902@nixpkgs.nixlore.dev>
References: <484902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484902#issuecomment-3814707585
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484902`
Commit: [`b5ac8c44d0c3935ece008cd0badbe93e86486550`](https://github.com/NixOS/nixpkgs/commit/b5ac8c44d0c3935ece008cd0badbe93e86486550) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b5ac8c44d0c3935ece008cd0badbe93e86486550..pull/484902/head))
Merge: [`f6d761d69365369bef767ae9a30724461652d484`](https://github.com/NixOS/nixpkgs/commit/f6d761d69365369bef767ae9a30724461652d484)

Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/21461075587

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- pgpool
- pgpool.dev
- pgpool.lib

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- pgpool
- pgpool.dev
- pgpool.lib

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- pgpool
- pgpool.dev
- pgpool.lib

---

Error logs: `x86_64-darwin`

pgpool
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/3lzj4hz6zw60v8f2rc8w9yvv2mb50l9w-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/4hgs2cnva900ksjv2vj4jcd1nk5i3ing-fix-parallel-build.patch
patching file src/parser/Makefile.am
applying patch /nix/store/3mlmph6mawsm965wrcbdalzfl8v7l5yc-darwin-strlcpy.patch
patching file src/Makefile.am
Hunk #2 FAILED at 105.
1 out of 2 hunks FAILED -- saving rejects to file src/Makefile.am.rej
patching file src/libs/pcp/Makefile.am
patching file src/test/regression/tests/010.rewrite_timestamp/timestamp/Makefile
patching file src/tools/pgenc/Makefile.am
patching file src/tools/pgmd5/Makefile.am
patching file src/tools/watchdog/Makefile.am
Hunk #1 FAILED at 1.
1 out of 3 hunks FAILED -- saving rejects to file src/tools/watchdog/Makefile.am.rej</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- pgpool
- pgpool.dev
- pgpool.lib

---

Error logs: `aarch64-darwin`

pgpool
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/3lzj4hz6zw60v8f2rc8w9yvv2mb50l9w-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/4hgs2cnva900ksjv2vj4jcd1nk5i3ing-fix-parallel-build.patch
patching file src/parser/Makefile.am
applying patch /nix/store/3mlmph6mawsm965wrcbdalzfl8v7l5yc-darwin-strlcpy.patch
patching file src/Makefile.am
Hunk #2 FAILED at 105.
1 out of 2 hunks FAILED -- saving rejects to file src/Makefile.am.rej
patching file src/libs/pcp/Makefile.am
patching file src/test/regression/tests/010.rewrite_timestamp/timestamp/Makefile
patching file src/tools/pgenc/Makefile.am
patching file src/tools/pgmd5/Makefile.am
patching file src/tools/watchdog/Makefile.am
Hunk #1 FAILED at 1.
1 out of 3 hunks FAILED -- saving rejects to file src/tools/watchdog/Makefile.am.rej</pre>
