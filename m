From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-id: 1.11.2 -> 1.13.1
Date: Wed, 08 Oct 2025 20:02:37 +0000
Message-ID: <449674.c3383036555@nixpkgs.nixlore.dev>
In-Reply-To: <449674@nixpkgs.nixlore.dev>
References: <449674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449674#issuecomment-3383036555
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449674`
Commit: [`55005f457282efc8d4fd390377640b51dbabca17`](https://github.com/NixOS/nixpkgs/commit/55005f457282efc8d4fd390377640b51dbabca17) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/55005f457282efc8d4fd390377640b51dbabca17..pull/449674/head))
Merge: [`08fd651cc551cd7cd07e80097086ffb87f7b69fb`](https://github.com/NixOS/nixpkgs/commit/08fd651cc551cd7cd07e80097086ffb87f7b69fb)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/18356063768

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-449674-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/38rfk1662b68fxci9vbk8jxv6y6kk52z-pocket-id-1.13.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-449674-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/ss90d4akhbzpsarfns14y7xvmj81b264-pocket-id-1.13.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pocket-id

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pocket-id

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- pocket-id

---

Error logs: `x86_64-darwin`

pocket-id
<pre>Building subPackage ./internal/utils/cookie
Building subPackage ./internal/utils/crypto
Building subPackage ./internal/utils/email
Building subPackage ./internal/utils/image
Building subPackage ./internal/utils/jwk
Building subPackage ./internal/utils/signals
Building subPackage ./internal/utils/sqlite
Building subPackage ./internal/utils/systemd
Building subPackage ./internal/utils/testing
Building subPackage ./resources
buildPhase completed in 5 minutes 39 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-9029-2408362636/source/backend/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x713
FAIL	github.com/pocket-id/pocket-id/backend/internal/bootstrap	2.074s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- pocket-id

---

Error logs: `aarch64-darwin`

pocket-id
<pre>Building subPackage ./internal/utils/cookie
Building subPackage ./internal/utils/crypto
Building subPackage ./internal/utils/email
Building subPackage ./internal/utils/image
Building subPackage ./internal/utils/jwk
Building subPackage ./internal/utils/signals
Building subPackage ./internal/utils/sqlite
Building subPackage ./internal/utils/systemd
Building subPackage ./internal/utils/testing
Building subPackage ./resources
buildPhase completed in 56 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-12407-1895855332/source/backend/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x5b8
FAIL	github.com/pocket-id/pocket-id/backend/internal/bootstrap	0.037s
FAIL</pre>
