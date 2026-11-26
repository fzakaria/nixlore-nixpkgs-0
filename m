From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dps8m: 3.1.0 -> 3.2.0
Date: Thu, 26 Nov 2026 02:59:57 +0000
Message-ID: <593043.c7181303933@nixpkgs.nixlore.dev>
In-Reply-To: <593043@nixpkgs.nixlore.dev>
References: <593043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593043#issuecomment-7181303933
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593043`
Commit: [`379da11b4e16bb9e9e79de67c2cd6315a992e0e9`](https://github.com/NixOS/nixpkgs/commit/379da11b4e16bb9e9e79de67c2cd6315a992e0e9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/379da11b4e16bb9e9e79de67c2cd6315a992e0e9..pull/593043/head))
Merge: [`98fb34fd1dd8e4c4dd8429dfc46a501c5078ffb8`](https://github.com/NixOS/nixpkgs/commit/98fb34fd1dd8e4c4dd8429dfc46a501c5078ffb8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45744804763/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c96izhbqmdv4187n5ma9cm0jzlbrk06q-dps8m-3.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/58ykxq8bmam0jpvbjsd76kfnrw3lgyj4-dps8m-3.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qiq0i5wl4wfs14ib42bac7f9j8b2j13p-dps8m-3.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dps8m

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dps8m

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dps8m
