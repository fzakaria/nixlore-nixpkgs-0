From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go-httpbin: init at 2.18.3, nixos/go-httpbin: init module
Date: Wed, 23 Jul 2025 11:18:26 +0000
Message-ID: <427717.c3107167275@nixpkgs.nixlore.dev>
In-Reply-To: <427717@nixpkgs.nixlore.dev>
References: <427717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427717#issuecomment-3107167275
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427717`
Commit: [`8fd4a7b58e560c013aadc177e0a6e513f5821fcf`](https://github.com/NixOS/nixpkgs/commit/8fd4a7b58e560c013aadc177e0a6e513f5821fcf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8fd4a7b58e560c013aadc177e0a6e513f5821fcf..pull/427717/head))
Merge: [`4c2a3892f32c511a205caffd0c792bf86020eb78`](https://github.com/NixOS/nixpkgs/commit/4c2a3892f32c511a205caffd0c792bf86020eb78)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16469014025

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427717-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/app4dy1kr4ajxlapwlby3p3hc1qx1f3w-go-httpbin-2.18.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-427717-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lsrlnw9mhy3rjdp4wag34pfi8p4xqm51-go-httpbin-2.18.3
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- go-httpbin

---

Error logs: `x86_64-linux`

go-httpbin
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd/go-httpbin
Building subPackage ./httpbin
Building subPackage ./httpbin/cmd
Building subPackage ./httpbin/digest
Building subPackage ./httpbin/websocket
Building subPackage ./internal/testing/assert
Building subPackage ./internal/testing/must
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
--- FAIL: TestSSE (0.00s)
    --- FAIL: TestSSE/handle_cancelation_during_stream (0.10s)
        handlers_test.go:3527: error making HTTP request: GET http://127.0.0.1:42059/sse?duration=900ms&amp;delay=0&amp;count=2: Get &quot;http://127.0.0.1:42059/sse?duration=900ms&amp;delay=0&amp;count=2&quot;: context deadline exceeded
FAIL
FAIL	github.com/mccutchen/go-httpbin/v2/httpbin	4.633s
FAIL</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- go-httpbin

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- go-httpbin

---

Error logs: `x86_64-darwin`

go-httpbin
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd/go-httpbin
Building subPackage ./httpbin
Building subPackage ./httpbin/cmd
Building subPackage ./httpbin/digest
Building subPackage ./httpbin/websocket
Building subPackage ./internal/testing/assert
Building subPackage ./internal/testing/must
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
--- FAIL: TestSSE (0.01s)
    --- FAIL: TestSSE/handle_cancelation_during_stream (0.10s)
        handlers_test.go:3527: error making HTTP request: GET http://127.0.0.1:49199/sse?duration=900ms&amp;delay=0&amp;count=2: Get &quot;http://127.0.0.1:49199/sse?duration=900ms&amp;delay=0&amp;count=2&quot;: context deadline exceeded
FAIL
FAIL	github.com/mccutchen/go-httpbin/v2/httpbin	6.276s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- go-httpbin
