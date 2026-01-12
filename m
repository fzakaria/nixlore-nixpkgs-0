From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] jjui: 0.9.8 -> 0.9.9
Date: Mon, 12 Jan 2026 07:18:45 +0000
Message-ID: <479259.c3737184102@nixpkgs.nixlore.dev>
In-Reply-To: <479259@nixpkgs.nixlore.dev>
References: <479259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479259#issuecomment-3737184102
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479259`
Commit: [`d366ec91e3cd48c6fb06a4e40d83173f3eeef173`](https://github.com/NixOS/nixpkgs/commit/d366ec91e3cd48c6fb06a4e40d83173f3eeef173) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d366ec91e3cd48c6fb06a4e40d83173f3eeef173..pull/479259/head))
Merge: [`151709104bfaa9a09f9576c82b566acfd824ab51`](https://github.com/NixOS/nixpkgs/commit/151709104bfaa9a09f9576c82b566acfd824ab51)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/20910753598

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479259-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/qd7aiqdymk0dxsbm5mv55p96ba1xgihb-jjui-0.9.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479259-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/yc6vjqf3ciqqkkg8qcmv3pkj4hb01cpc-jjui-0.9.9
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
buildPhase completed in 1 minutes 25 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
--- FAIL: TestServerAskpass (0.03s)
    server_test.go:162: failed to listen: listen tcp 127.0.0.1:0: bind: operation not permitted
FAIL
FAIL	github.com/idursun/jjui/internal/askpass	0.456s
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
--- FAIL: TestServerAskpass (0.00s)
    server_test.go:162: failed to listen: listen tcp 127.0.0.1:0: bind: operation not permitted
FAIL
FAIL	github.com/idursun/jjui/internal/askpass	0.012s
FAIL</pre>
