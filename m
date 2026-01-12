From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.9.8 -> 0.9.9
Date: Mon, 12 Jan 2026 08:02:45 +0000
Message-ID: <478365.c3737306506@nixpkgs.nixlore.dev>
In-Reply-To: <478365@nixpkgs.nixlore.dev>
References: <478365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478365#issuecomment-3737306506
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 478365`
Commit: [`6c4b78c26125b674778e0d8ac3b3607a77476b9a`](https://github.com/NixOS/nixpkgs/commit/6c4b78c26125b674778e0d8ac3b3607a77476b9a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c4b78c26125b674778e0d8ac3b3607a77476b9a..pull/478365/head))
Merge: [`4c22da0bbf8128b0fe314ec7a16e826f3708dfc7`](https://github.com/NixOS/nixpkgs/commit/4c22da0bbf8128b0fe314ec7a16e826f3708dfc7)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/20911655790

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-478365-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/g4r7q4da3qld21d7gmhkzvfcknl121p6-jjui-0.9.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-478365-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/zqng7kxc6qhi096g5l6rz2q180xmw320-jjui-0.9.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jjui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jjui

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- jjui

---

Error logs: `x86_64-darwin`

jjui
<pre>Building subPackage ./internal/ui/operations/revert
Building subPackage ./internal/ui/operations/set_parents
Building subPackage ./internal/ui/operations/squash
Building subPackage ./internal/ui/oplog
Building subPackage ./internal/ui/password
Building subPackage ./internal/ui/preview
Building subPackage ./internal/ui/redo
Building subPackage ./internal/ui/revisions
Building subPackage ./internal/ui/revset
Building subPackage ./internal/ui/status
Building subPackage ./internal/ui/undo
Building subPackage ./test
buildPhase completed in 1 minutes 47 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
--- FAIL: TestServerAskpass (0.03s)
    server_test.go:162: failed to listen: listen tcp 127.0.0.1:0: bind: operation not permitted
FAIL
FAIL	github.com/idursun/jjui/internal/askpass	0.476s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- jjui

---

Error logs: `aarch64-darwin`

jjui
<pre>Building subPackage ./internal/ui/operations/rebase
Building subPackage ./internal/ui/operations/revert
Building subPackage ./internal/ui/operations/set_parents
Building subPackage ./internal/ui/operations/squash
Building subPackage ./internal/ui/oplog
Building subPackage ./internal/ui/password
Building subPackage ./internal/ui/preview
Building subPackage ./internal/ui/redo
Building subPackage ./internal/ui/revisions
Building subPackage ./internal/ui/revset
Building subPackage ./internal/ui/status
Building subPackage ./internal/ui/undo
Building subPackage ./test
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
--- FAIL: TestServerAskpass (0.01s)
    server_test.go:162: failed to listen: listen tcp 127.0.0.1:0: bind: operation not permitted
FAIL
FAIL	github.com/idursun/jjui/internal/askpass	0.019s
FAIL</pre>
