From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swt: 4.34 -> 4.41
Date: Wed, 21 Jan 2026 06:05:00 +0000
Message-ID: <482179.c3776355613@nixpkgs.nixlore.dev>
In-Reply-To: <482179@nixpkgs.nixlore.dev>
References: <482179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482179#issuecomment-3776355613
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482179`
Commit: [`628f5395a9c739a24f14cb0fd67458ae10869548`](https://github.com/NixOS/nixpkgs/commit/628f5395a9c739a24f14cb0fd67458ae10869548) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/628f5395a9c739a24f14cb0fd67458ae10869548..pull/482179/head))
Merge: [`5f301409b0661835339076fbc787ced6a5b8cd44`](https://github.com/NixOS/nixpkgs/commit/5f301409b0661835339076fbc787ced6a5b8cd44)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/21199001217

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-482179-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yh90h0lqgxjn7bmhagpzcdy3nngb7wqp-biglybt-3.9.0.0 \
  /nix/store/96dl2fmyrdnclkjxjj4qrz34l7qrblay-dataexplorer-3.9.3 \
  /nix/store/djdb3q86nzxif2mwp698hb9cqknirffq-ipscan-3.9.2 \
  /nix/store/6v1a51b4zfx6z9l2d213vmd1hlxnw1pv-swt-4.38 \
  /nix/store/5x2mb1pcgmfy4pisx10fajwmhxxfkri0-tuxguitar-1.6.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-482179-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fijaaz4hfgi3896qd6885r2ys5wz8y92-biglybt-3.9.0.0 \
  /nix/store/a714iab81gldcd6w6cxrxzmw3lnjwxdm-swt-4.38
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-482179-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fj9qz4phqnr91ljj5w4x2xgbyahkdwrk-swt-4.38
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- ipscan (angryipscanner)
- biglybt
- dataexplorer
- swt
- tuxguitar

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- biglybt
- swt

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- biglybt

  :white_check_mark: 1 package built:

- swt

---

Error logs: `aarch64-darwin`

biglybt
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/80a5lsjwmiiga41wqblmfbdigxn1g97l-GitHub_BiglyBT_unix.tar.gz
source root is biglybt
setting SOURCE_DATE_EPOCH to timestamp 1756877827 of file &quot;biglybt/.install4j/build.uuid&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
ln: failed to create symbolic link &#x27;./biglybt&#x27;: File exists</pre>
