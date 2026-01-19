From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuplot: migrate to by-name, switch to finalAttrs
Date: Mon, 19 Jan 2026 16:27:23 +0000
Message-ID: <481675.c3769213021@nixpkgs.nixlore.dev>
In-Reply-To: <481675@nixpkgs.nixlore.dev>
References: <481675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481675#issuecomment-3769213021
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481675`
Commit: [`fa9ceb14a4e7c14871dbb8d0149229ef744bb6dc`](https://github.com/NixOS/nixpkgs/commit/fa9ceb14a4e7c14871dbb8d0149229ef744bb6dc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fa9ceb14a4e7c14871dbb8d0149229ef744bb6dc..pull/481675/head))
Merge: [`22efabad0fc9b184162935cbf659d9764dd8322b`](https://github.com/NixOS/nixpkgs/commit/22efabad0fc9b184162935cbf659d9764dd8322b)

Logs: https://github.com/guylamar2006/nixpkgs-review-gha/actions/runs/21144347648

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- coqPackages.interval
- coqPackages.libvalidsdp
- coqPackages.mathcomp-infotheo
- coqPackages.validsdp
- gnuplot_qt

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- coqPackages.interval
- coqPackages.libvalidsdp
- coqPackages.mathcomp-infotheo
- coqPackages.validsdp
- gnuplot_qt

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- coqPackages.interval
- coqPackages.libvalidsdp
- coqPackages.mathcomp-infotheo
- coqPackages.validsdp

  :white_check_mark: 1 package built:

- gnuplot_qt

---

Error logs: `x86_64-darwin`

coqPackages.interval
<pre>  218 |         #define __deprecated_msg(_msg) __attribute__((__deprecated__(_msg)))
      |                                                       ^
2 warnings generated.

=== Summary ===
Vernacular directory    $out/lib/coq/9.0/user-contrib/Interval
Plugin directory        /nix/store/f65iz4jdz4dcg3v8w8yy4bdi9ai0c7vb-coq9.0-interval-4.11.3/lib/ocaml/4.14.2/site-lib//coq-interval
Primitive floats        yes
Language tactics        yes
Plot tactic             native bytecode

configure: creating ./config.status
config.status: creating Remakefile
config.status: creating src/Plot.v
config.status: creating src/Missing/Int63Compat.v
config.status: creating src/Missing/MathComp1or2.v
configurePhase completed in 49 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Failed to create server: Operation not permitted</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- coqPackages.interval
- coqPackages.libvalidsdp
- coqPackages.mathcomp-infotheo
- coqPackages.validsdp

  :white_check_mark: 1 package built:

- gnuplot_qt

---

Error logs: `aarch64-darwin`

coqPackages.interval
<pre>/nix/store/1b9inc48934yzc0m2w8j9sbva9svqhfy-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/sys/cdefs.h:218:48: note: expanded from macro &#x27;__deprecated_msg&#x27;
  218 |         #define __deprecated_msg(_msg) __attribute__((__deprecated__(_msg)))
      |                                                       ^
2 warnings generated.

=== Summary ===
Vernacular directory    $out/lib/coq/9.0/user-contrib/Interval
Plugin directory        /nix/store/c5k0s7q2mamgi6bbzk57mzw02hk1z147-coq9.0-interval-4.11.3/lib/ocaml/4.14.2/site-lib//coq-interval
Primitive floats        yes
Language tactics        yes
Plot tactic             native bytecode

configure: creating ./config.status
config.status: creating Remakefile
config.status: creating src/Plot.v
config.status: creating src/Missing/Int63Compat.v
config.status: creating src/Missing/MathComp1or2.v
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Failed to create server: Operation not permitted</pre>
