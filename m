From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bbox: init at 0.6.2; t-rex: drop
Date: Wed, 24 Sep 2025 10:23:24 +0000
Message-ID: <445739.c3327644076@nixpkgs.nixlore.dev>
In-Reply-To: <445739@nixpkgs.nixlore.dev>
References: <445739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445739#issuecomment-3327644076
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445739`
Commit: [`852b325816b8738fdf1eac60eed78962231b6620`](https://github.com/NixOS/nixpkgs/commit/852b325816b8738fdf1eac60eed78962231b6620) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/852b325816b8738fdf1eac60eed78962231b6620..pull/445739/head))
Merge: [`98cc1d4c2b96611a5c2132764df6c0983ef58cc7`](https://github.com/NixOS/nixpkgs/commit/98cc1d4c2b96611a5c2132764df6c0983ef58cc7)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/17973054952

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 7 packages failed to build:

- bbox
- bbox.component-asset
- bbox.component-feature
- bbox.component-map
- bbox.component-processes
- bbox.component-routing
- bbox.component-tile

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `x86_64-linux`

bbox
<pre>
running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

   Doc-tests bbox_tile_server

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
checkPhase completed in 58 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
/nix/store/jrw7q6v8q74hhv43zgpq7i4jmxj9nwlj-stdenv-linux/setup: line 1608: component-feature: invalid variable name</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 7 packages failed to build:

- bbox
- bbox.component-asset
- bbox.component-feature
- bbox.component-map
- bbox.component-processes
- bbox.component-routing
- bbox.component-tile

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `aarch64-linux`

bbox
<pre>
running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

   Doc-tests bbox_tile_server

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
checkPhase completed in 39 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
/nix/store/fp4bszjavnlf2v14j5asdyv2b8igc5cf-stdenv-linux/setup: line 1608: component-feature: invalid variable name</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 7 packages failed to build:

- bbox
- bbox.component-asset
- bbox.component-feature
- bbox.component-map
- bbox.component-processes
- bbox.component-routing
- bbox.component-tile

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `x86_64-darwin`

bbox
<pre>
running 0 tests

test result: ok(B. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

   Doc-tests bbox_tile_server

running 0 tests

test result: ok(B. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
checkPhase completed in 1 minutes 33 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
/nix/store/bih3vjig4if6jy5i92m4wzqkqvrixnxq-stdenv-darwin/setup: line 1616: component-feature: invalid variable name</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 7 packages failed to build:

- bbox
- bbox.component-asset
- bbox.component-feature
- bbox.component-map
- bbox.component-processes
- bbox.component-routing
- bbox.component-tile

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `aarch64-darwin`

bbox
<pre>
running 0 tests

test result: ok(B. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

   Doc-tests bbox_tile_server

running 0 tests

test result: ok(B. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
checkPhase completed in 52 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
/nix/store/pgrkqlci4gld1kp0qdhjzp1zazxblj2b-stdenv-darwin/setup: line 1616: component-feature: invalid variable name</pre>
