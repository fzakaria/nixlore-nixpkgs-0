From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.11] zita-convolver: update license
Date: Tue, 16 Dec 2025 01:02:55 +0000
Message-ID: <471203.c3658245835@nixpkgs.nixlore.dev>
In-Reply-To: <471203@nixpkgs.nixlore.dev>
References: <471203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471203#issuecomment-3658245835
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471203`
Commit: [`93a587b089bd709ba0fe561ed203cd879fc53f93`](https://github.com/NixOS/nixpkgs/commit/93a587b089bd709ba0fe561ed203cd879fc53f93) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/93a587b089bd709ba0fe561ed203cd879fc53f93..pull/471203/head))
Merge: [`5aaa04ceb42acdcd9afffcfffdf9023035e6d618`](https://github.com/NixOS/nixpkgs/commit/5aaa04ceb42acdcd9afffcfffdf9023035e6d618)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20252371562

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471203-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cbmfjk427y6xh21shib3s4p48mfzn38d-dsp-2.0 \
  /nix/store/iw7fqzqipp6f47k5rwidnxcdvkbvynwa-easyeffects-8.0.6 \
  /nix/store/gzw9kqdv82hp1iv9r0fgi8mxg41p3ghw-easyeffects-8.0.6-debug \
  /nix/store/bd57aws1fx86y0kpji58qcsq7kgxkpnq-gnome-shell-extension-easyeffects-preset-selector-29 \
  /nix/store/9dj2pb82ilamqlagf9nmy1bkqp9kl55z-guitarix-0.46.0 \
  /nix/store/ca8v2pjmhh1j1z58igjkgzq8mnpgdsjf-jconvolver-1.1.0 \
  /nix/store/nhw6fb4bqm6psdvvv75illjmcvrib2i5-jconvolver-1.1.0-bin \
  /nix/store/z06226kr8g77r4ilxb9hla538wjwdqyq-jconvolver-1.1.0-doc \
  /nix/store/6q2d62l7mh5djycp7nxd5ihbw504ypmf-kapitonov-plugins-pack-1.2.1 \
  /nix/store/373p4hknw6z9yngqhrhhkx0avw5kiz61-pulseeffects-4.8.7-unstable-2024-09-17 \
  /nix/store/gg04jp9qpqkzjbmigrlzdpjb5naxh7iq-x42-plugins-20251025 \
  /nix/store/s310vb6f6nxwij74c3cag8sp8xmxg7zb-zita-convolver-4.0.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471203-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q7xc3vi05iy7hl4cb2hh3qkasvm9mi03-dsp-2.0 \
  /nix/store/z8amm3xx42jhmladmrchys7hk0nrarz4-easyeffects-8.0.6 \
  /nix/store/30pvzkcss8zf7z3w62qm78r2dl504vid-easyeffects-8.0.6-debug \
  /nix/store/g60pfc8azdiqxgr55cz9zji4qkn54raq-gnome-shell-extension-easyeffects-preset-selector-29 \
  /nix/store/8gzzy84j84c0cwkxxabqzyqxbw4dl880-guitarix-0.46.0 \
  /nix/store/jajwvp3kjb560djd6ccbhzhzncn0sd6v-jconvolver-1.1.0 \
  /nix/store/3khd20ga7dlfisx21hzmvdhl5azvr5ir-jconvolver-1.1.0-bin \
  /nix/store/mb6fwj19gkwlarl0bgb8kd58d24k93jm-jconvolver-1.1.0-doc \
  /nix/store/ibr3rnp56p1l2q265340hy5fg2x8jnmd-kapitonov-plugins-pack-1.2.1 \
  /nix/store/8nhmfrrlgw3z4cb1j8iws5j56j7q7gzz-pulseeffects-4.8.7-unstable-2024-09-17 \
  /nix/store/ryl8r51aib6pq2x59q1952i5v7rnclky-zita-convolver-4.0.3
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- ir-lv2

  :white_check_mark: 12 packages built:

- dsp
- easyeffects
- easyeffects.debug
- gnomeExtensions.easyeffects-preset-selector
- guitarix
- jconvolver
- jconvolver.bin
- jconvolver.doc
- kapitonov-plugins-pack
- pulseeffects-legacy
- x42-plugins
- zita-convolver

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ir-lv2

  :white_check_mark: 11 packages built:

- dsp
- easyeffects
- easyeffects.debug
- gnomeExtensions.easyeffects-preset-selector
- guitarix
- jconvolver
- jconvolver.bin
- jconvolver.doc
- kapitonov-plugins-pack
- pulseeffects-legacy
- zita-convolver

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
