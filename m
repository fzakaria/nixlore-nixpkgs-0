From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typescript_7: remove $out/bin/tsgo
Date: Tue, 08 Sep 2026 02:21:29 +0000
Message-ID: <560917.c5578132549@nixpkgs.nixlore.dev>
In-Reply-To: <560917@nixpkgs.nixlore.dev>
References: <560917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560917#issuecomment-5578132549
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for reviewing and merging!

---

https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/34141857228

`mediaharbor` error is not related to this change.

* https://github.com/NixOS/nixpkgs/pull/560969
* https://github.com/NixOS/nixpkgs/pull/560951

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560917`
Commit: `0d7d82b7c93e4f89b8cbbcddc799c7af2360457f`

---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- ags_1
- convertx
- element-desktop
- haskellPackages.aeson-typescript
- haskellPackages.servant-typescript
- ignition
- ironcalc
- mcp-server-filesystem
- mcp-server-memory
- mcp-server-sequential-thinking
- mediaharbor
- qui
- typescript (typescript_7)

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mediaharbor

  :white_check_mark: 11 packages built:

- ags_1
- convertx
- element-desktop
- haskellPackages.aeson-typescript
- haskellPackages.servant-typescript
- ignition
- mcp-server-filesystem
- mcp-server-memory
- mcp-server-sequential-thinking
- qui
- typescript (typescript_7)

---

mediaharbor
<pre>
test result: ok. 23 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

   Doc-tests mediaharbor_core

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
checkPhase completed in 5 minutes 10 seconds
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install: cannot stat &#x27;target/x86_64-unknown-linux-gnu/release/mediaharbor&#x27;: No such file or directory</pre>

---
### `aarch64-darwin`

  :white_check_mark: 8 packages built:

- element-desktop
- haskellPackages.aeson-typescript
- haskellPackages.servant-typescript
- mcp-server-filesystem
- mcp-server-memory
- mcp-server-sequential-thinking
- qui
- typescript (typescript_7)
