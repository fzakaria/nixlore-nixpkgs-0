From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbe: 1.2 -> 1.3
Date: Sat, 20 Jun 2026 22:35:35 +0000
Message-ID: <526941.c4760187776@nixpkgs.nixlore.dev>
In-Reply-To: <526941@nixpkgs.nixlore.dev>
References: <526941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526941#issuecomment-4760187776
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526941`
Commit: [`a04e63ed96c0cb6ccb0dc72cad18f96d63914f32`](https://github.com/NixOS/nixpkgs/commit/a04e63ed96c0cb6ccb0dc72cad18f96d63914f32) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a04e63ed96c0cb6ccb0dc72cad18f96d63914f32..pull/526941/head))
Merge: [`ac2d36d72dd3e29e2cf3b74d33faba8dc40e9dbe`](https://github.com/NixOS/nixpkgs/commit/ac2d36d72dd3e29e2cf3b74d33faba8dc40e9dbe)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/27885833961

---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- bonsai
- hare
- hareHook
- hareThirdParty.hare-compress
- hareThirdParty.hare-ev
- hareThirdParty.hare-http
- hareThirdParty.hare-json
- hareThirdParty.hare-ssh
- hareThirdParty.hare-toml
- hareThirdParty.hare-xml
- harec
- haredo
- haredoc
- himitsu
- qbe
- treecat

---
### `aarch64-linux`

  :x: 1 package failed to build:

- bonsai

  :white_check_mark: 15 packages built:

- hare
- hareHook
- hareThirdParty.hare-compress
- hareThirdParty.hare-ev
- hareThirdParty.hare-http
- hareThirdParty.hare-json
- hareThirdParty.hare-ssh
- hareThirdParty.hare-toml
- hareThirdParty.hare-xml
- harec
- haredo
- haredoc
- himitsu
- qbe
- treecat

---

bonsai
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/83hdz6hdi3cyjqpd6yxa0lq2wz3638kd-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4 SHELL=/nix/store/zm75q602pac1pp3yv2za4zf9wj36dd76-bash-5.3p9/bin/bash PREFIX=/nix/store/c4v2av5qhplsaqfvj585cipyw4whxfhl-bonsai-1.5.1
hare build  -o bonsaid cmd/bonsaid/
hare build  -o bonsaictl cmd/bonsaictl/
Could not open module &#x27;errors&#x27;: typedef variable $HARE_TD_errors not set
/nix/store/35llgbfdcr60qk7xrq85y9xr0llpz6ga-harec-0.26.0/bin/harec for net (/nix/store/fnp0n08k85638y8viflsg4a7g3lml771-hare-0.26.0.1/src/hare/stdlib/net) exited with status 1
make: *** [Makefile:21: bonsaictl] Error 255
make: *** Waiting for unfinished jobs....</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- qbe

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- qbe
