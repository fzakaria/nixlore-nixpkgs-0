From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bencher-cli: 0.6.16 -> 0.6.17
Date: Sun, 22 Nov 2026 20:19:27 +0000
Message-ID: <591773.c7085155384@nixpkgs.nixlore.dev>
In-Reply-To: <591773@nixpkgs.nixlore.dev>
References: <591773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591773#issuecomment-7085155384
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591773`
Commit: [`f5d1834e7ecbf5e90db97abc0a8e21ed0a71ff04`](https://github.com/NixOS/nixpkgs/commit/f5d1834e7ecbf5e90db97abc0a8e21ed0a71ff04) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f5d1834e7ecbf5e90db97abc0a8e21ed0a71ff04..pull/591773/head))
Merge: [`f02b47293fc90260285771d6769f9eb8822b741e`](https://github.com/NixOS/nixpkgs/commit/f02b47293fc90260285771d6769f9eb8822b741e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45063691517/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fd6xm27dn2p0l44a0rxgbm4i9hikh1wp-bencher-cli-0.6.17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r6jwj8lqffx3jy0m3vj0nmsgbdqwqgvl-bencher-cli-0.6.17
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kfsx5j86skg36vljs2vc5qiarnp1hrrf-bencher-cli-0.6.17
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bencher-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bencher-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bencher-cli
