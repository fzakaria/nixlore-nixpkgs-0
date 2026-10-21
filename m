From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-task: 3.53.1 -> 3.55.0
Date: Wed, 21 Oct 2026 03:56:47 +0000
Message-ID: <571117.c6307658465@nixpkgs.nixlore.dev>
In-Reply-To: <571117@nixpkgs.nixlore.dev>
References: <571117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571117#issuecomment-6307658465
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 571117`
Commit: [`072ccdb91c9a15185c11663e569d111767eff808`](https://github.com/NixOS/nixpkgs/commit/072ccdb91c9a15185c11663e569d111767eff808) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/072ccdb91c9a15185c11663e569d111767eff808..pull/571117/head))
Merge: [`5135519b1b14179862d253b4eeea27b15d4de40f`](https://github.com/NixOS/nixpkgs/commit/5135519b1b14179862d253b4eeea27b15d4de40f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39537463627/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/id60q1i7ndgipqmhq54xdkkws2h3niz1-go-task-3.54.0 \
  /nix/store/jvfc6yrmr04vw75pj2dn8vafhrgpfvlj-arduino-ci-0.2.0 \
  /nix/store/r7zhd26knk12drmnb227y4rv9asn96r5-stirling-pdf-3.1.0 \
  /nix/store/5yvrqx1wpnjp1ydvl9wrh5cyf5viarsb-stirling-pdf-desktop-3.1.0 \
  /nix/store/mbrqy753rgwgcfa07cih79mlnygv2l3g-immich-kiosk-0.44.2 \
  /nix/store/xj5cvkzkn3qigj7w1rmk400habipxchh-go-mockery-3.8.1 \
  /nix/store/6vr09rc7f87zn18v3snpl8wgylck0lby-sesh-2.33.0 \
  /nix/store/ilgsc30ndnsl2s8vl8phng7czqdik0s3-arduino-cli-1.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0n9w2cwg1ry5q7qdxdgjsrgi8ld7qdbv-go-mockery-3.8.1 \
  /nix/store/hdm2h6lsp51si93867j9l9nck9kx05ac-sesh-2.33.0 \
  /nix/store/yw7y0jsg55lr7h3ydx7ifzz8riivbg9x-go-task-3.54.0 \
  /nix/store/9gqnbbkix4r5bh6hdxrm3izc3vvaq0yd-stirling-pdf-desktop-3.1.0 \
  /nix/store/lj9mi5miaiqilz2ygvwyxax5ny6cq20h-immich-kiosk-0.44.2 \
  /nix/store/3awr7af52wrqn22071dq4mzfsf4hzj0q-arduino-ci-0.2.0 \
  /nix/store/z4qpvlx5mvffidf5yhlxcy30q57z4iiw-arduino-cli-1.5.1 \
  /nix/store/s2y7a0x668k84apblls4ifq9zhskbjxx-stirling-pdf-3.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9x7020dqcxxilqmi1brl6mhdz5v8gmfg-sesh-2.33.0 \
  /nix/store/47skpq7f6a2hy392i5xiamlvdyimp0mk-immich-kiosk-0.44.2 \
  /nix/store/x6p9kx17x695d4q60hlmijyg7wv66dvp-go-task-3.54.0 \
  /nix/store/flknxgyxnf5bazcpda1kc8759f61787f-go-mockery-3.8.1
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- go-mockery
- go-task
- immich-kiosk
- sesh
- arduino-cli
- arduino-ci
- stirling-pdf
- stirling-pdf-desktop

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- go-mockery
- go-task
- immich-kiosk
- sesh
- arduino-cli
- arduino-ci
- stirling-pdf
- stirling-pdf-desktop

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- stirling-pdf
- stirling-pdf-desktop

  :white_check_mark: 4 packages built:

- go-mockery
- go-task
- immich-kiosk
- sesh
