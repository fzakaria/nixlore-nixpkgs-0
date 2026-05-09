From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-feature-combinations: init at 0.0.52
Date: Sat, 09 May 2026 14:17:49 +0000
Message-ID: <518134.c4412727443@nixpkgs.nixlore.dev>
In-Reply-To: <518134@nixpkgs.nixlore.dev>
References: <518134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518134#issuecomment-4412727443
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518134`
Commit: [`38dff69a316512e8a4475642dc3d3f961b5d252a`](https://github.com/NixOS/nixpkgs/commit/38dff69a316512e8a4475642dc3d3f961b5d252a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/38dff69a316512e8a4475642dc3d3f961b5d252a..pull/518134/head))
Merge: [`3eda21574970bbf0e564378a16c8871db20dbb29`](https://github.com/NixOS/nixpkgs/commit/3eda21574970bbf0e564378a16c8871db20dbb29)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/25603064512

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518134-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/43v8gxnp0yzdllsskg9xlpjj7lxxs0vc-cargo-feature-combinations-0.0.52 \
  /nix/store/l3r51x14bxzwlwibjfjrvwxdvaxbkigf-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518134-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/7ss58593zziili7z6i1qmcddd27kdj5m-cargo-feature-combinations-0.0.52 \
  /nix/store/rhd1spfv88frr3riigvmqvd2r56rqmj7-config-nix-unit
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518134-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/453xpxa9w2v32f5f2v02ls9fbq9gxa5k-cargo-feature-combinations-0.0.52 \
  /nix/store/6akbj4h01wn72v4h2l4pf7ix2vpn3r9p-config-nix-unit
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- cargo-feature-combinations
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- cargo-feature-combinations
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- cargo-feature-combinations
- tests.config-nix-unit
