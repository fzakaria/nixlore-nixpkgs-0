From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opa-envoy-plugin: 1.21.2-envoy-3 -> 1.22.0-envoy
Date: Fri, 30 Oct 2026 05:45:02 +0000
Message-ID: <580580.c6515934693@nixpkgs.nixlore.dev>
In-Reply-To: <580580@nixpkgs.nixlore.dev>
References: <580580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580580#issuecomment-6515934693
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580580`
Commit: [`a780734c2889fc7dea1f36f18ad7867772d641f7`](https://github.com/NixOS/nixpkgs/commit/a780734c2889fc7dea1f36f18ad7867772d641f7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a780734c2889fc7dea1f36f18ad7867772d641f7..pull/580580/head))
Merge: [`114ebc031bd64d33d9362c5d507c1d755788e5c4`](https://github.com/NixOS/nixpkgs/commit/114ebc031bd64d33d9362c5d507c1d755788e5c4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41008816588/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8hkjl26jdgf70p6x4gajnx1la4qy1hff-opa-envoy-plugin-1.22.0-envoy
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0zfznk5qicpkdr9369r22ygdgc5zzj12-opa-envoy-plugin-1.22.0-envoy
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- opa-envoy-plugin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- opa-envoy-plugin

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- opa-envoy-plugin
