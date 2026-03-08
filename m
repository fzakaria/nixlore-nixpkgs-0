From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] racket{,-minimal}: fix update script, 9.0 -> 9.1, remove obsolete patch
Date: Sun, 08 Mar 2026 14:46:54 +0000
Message-ID: <496512.c4019184591@nixpkgs.nixlore.dev>
In-Reply-To: <496512@nixpkgs.nixlore.dev>
References: <496512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496512#issuecomment-4019184591
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496512`
Commit: [`5318487dfe1d3096984792f97feae95d3a0e33b9`](https://github.com/NixOS/nixpkgs/commit/5318487dfe1d3096984792f97feae95d3a0e33b9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5318487dfe1d3096984792f97feae95d3a0e33b9..pull/496512/head))
Merge: [`8c7ae959de8e002dcf19ef1898d24708afeb80ab`](https://github.com/NixOS/nixpkgs/commit/8c7ae959de8e002dcf19ef1898d24708afeb80ab)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22822779174

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496512-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/51vhn7xbb04h0l8rqw9gp4r5igbvifs8-racket-9.1 \
  /nix/store/nx4qjkilm0q2h5y1hg8fpl9c41j6nib9-racket-9.1 \
  /nix/store/6bwjvn5hz0f7j4qfh6cxmvksbkz7qjmm-vscode-extension-evzen-wybitul-magic-racket-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496512-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/v2dhf6hl0hgj15xm8bwzdybqrlsppmnv-racket-9.1 \
  /nix/store/53zhaspbjifm8dv253vsl0lkf2g1iwzq-racket-9.1 \
  /nix/store/cqx1ws1wcgsh0i0x06ah4l0wjsc87fcr-vscode-extension-evzen-wybitul-magic-racket-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- racket
- racket-minimal
- vscode-extensions.eugleo.magic-racket

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- racket
- racket-minimal
- vscode-extensions.eugleo.magic-racket

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- racket
- racket-minimal
- vscode-extensions.eugleo.magic-racket

---

Error logs: `x86_64-darwin`

racket
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/yn0ix81y9wqfqn737h7kisyy4hls65ss-racket-9.1-src.tgz
source root is racket-9.1
setting SOURCE_DATE_EPOCH to timestamp 1771714954 of file &quot;racket-9.1/README&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/gq4afff0b96n8hqgcrhiyvv0zprqaf46-force-remove-codesign-then-add.patch
patching file src/mac/codesign.rkt
Hunk #1 FAILED at 18.
1 out of 1 hunk FAILED -- saving rejects to file src/mac/codesign.rkt.rej</pre>

racket-minimal
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/81cciqdrs9chcm58163s6gi57qv0n852-racket-minimal-9.1-src.tgz
source root is racket-9.1
setting SOURCE_DATE_EPOCH to timestamp 1771712109 of file &quot;racket-9.1/etc/config.rktd&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/gq4afff0b96n8hqgcrhiyvv0zprqaf46-force-remove-codesign-then-add.patch
patching file src/mac/codesign.rkt
Hunk #1 FAILED at 18.
1 out of 1 hunk FAILED -- saving rejects to file src/mac/codesign.rkt.rej</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- racket
- racket-minimal
- vscode-extensions.eugleo.magic-racket

---

Error logs: `aarch64-darwin`

racket
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/yn0ix81y9wqfqn737h7kisyy4hls65ss-racket-9.1-src.tgz
source root is racket-9.1
setting SOURCE_DATE_EPOCH to timestamp 1771714954 of file &quot;racket-9.1/README&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/gq4afff0b96n8hqgcrhiyvv0zprqaf46-force-remove-codesign-then-add.patch
patching file src/mac/codesign.rkt
Hunk #1 FAILED at 18.
1 out of 1 hunk FAILED -- saving rejects to file src/mac/codesign.rkt.rej</pre>

racket-minimal
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/81cciqdrs9chcm58163s6gi57qv0n852-racket-minimal-9.1-src.tgz
source root is racket-9.1
setting SOURCE_DATE_EPOCH to timestamp 1771712109 of file &quot;racket-9.1/etc/config.rktd&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/gq4afff0b96n8hqgcrhiyvv0zprqaf46-force-remove-codesign-then-add.patch
patching file src/mac/codesign.rkt
Hunk #1 FAILED at 18.
1 out of 1 hunk FAILED -- saving rejects to file src/mac/codesign.rkt.rej</pre>
