From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wild-unwrapped: 0.8.0 -> 0.9.0
Date: Mon, 25 May 2026 22:36:16 +0000
Message-ID: <523514.c4537703506@nixpkgs.nixlore.dev>
In-Reply-To: <523514@nixpkgs.nixlore.dev>
References: <523514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523514#issuecomment-4537703506
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523514`
Commit: `925454ee4a10621df07206817c4c00ba314943a2`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- wild
- wild-unwrapped

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- wild
- wild-unwrapped

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- wild
- wild-unwrapped

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- wild
- wild-unwrapped

---

Error logs: `x86_64-darwin`

wild-unwrapped
<pre>   Compiling atomic-take v1.1.0
   Compiling bytesize v2.3.1
    Finished `release` profile [optimized] target(s) in 2m 23s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 3 minutes 21 seconds
Running phase: installPhase
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-31278-625119293/ in /nix/store/9nq6mvxkz25m4i5a4p5awjl7vis4lsp9-wild-unwrapped-0.9.0...
patching script interpreter paths in /nix/store/9nq6mvxkz25m4i5a4p5awjl7vis4lsp9-wild-unwrapped-0.9.0
stripping (with command strip and flags -S) in  /nix/store/9nq6mvxkz25m4i5a4p5awjl7vis4lsp9-wild-unwrapped-0.9.0/bin
Running phase: installCheckPhase
Executing versionCheckPhase
Did not find version 0.9.0 in the output of the command /nix/store/9nq6mvxkz25m4i5a4p5awjl7vis4lsp9-wild-unwrapped-0.9.0/bin/wild --version
wild: error: unrecognized option(s): --version
Did not find version 0.9.0 in the output of the command /nix/store/9nq6mvxkz25m4i5a4p5awjl7vis4lsp9-wild-unwrapped-0.9.0/bin/wild --help
wild: error: unrecognized option(s): --help</pre>

---

Error logs: `aarch64-darwin`

wild-unwrapped
<pre>   Compiling wild-linker v0.9.0 (/nix/var/nix/builds/nix-31270-576472171/source/wild)
   Compiling colosseum v0.2.2
    Finished `release` profile [optimized] target(s) in 1m 31s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 2 minutes 10 seconds
Running phase: installPhase
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-31270-576472171/ in /nix/store/rmj57chg13sqdpz4mwwj03nkl8n2yry5-wild-unwrapped-0.9.0...
patching script interpreter paths in /nix/store/rmj57chg13sqdpz4mwwj03nkl8n2yry5-wild-unwrapped-0.9.0
stripping (with command strip and flags -S) in  /nix/store/rmj57chg13sqdpz4mwwj03nkl8n2yry5-wild-unwrapped-0.9.0/bin
Running phase: installCheckPhase
Executing versionCheckPhase
Did not find version 0.9.0 in the output of the command /nix/store/rmj57chg13sqdpz4mwwj03nkl8n2yry5-wild-unwrapped-0.9.0/bin/wild --version
wild: error: unrecognized option(s): --version
Did not find version 0.9.0 in the output of the command /nix/store/rmj57chg13sqdpz4mwwj03nkl8n2yry5-wild-unwrapped-0.9.0/bin/wild --help
wild: error: unrecognized option(s): --help</pre>
