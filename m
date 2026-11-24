From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quint: 0.33.1 -> 0.35.0
Date: Tue, 24 Nov 2026 05:19:15 +0000
Message-ID: <592314.c7122836674@nixpkgs.nixlore.dev>
In-Reply-To: <592314@nixpkgs.nixlore.dev>
References: <592314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592314#issuecomment-7122836674
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592314`
Commit: [`44f16d175bead4e62063fd3f2edb4ba6e9587b22`](https://github.com/NixOS/nixpkgs/commit/44f16d175bead4e62063fd3f2edb4ba6e9587b22) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/44f16d175bead4e62063fd3f2edb4ba6e9587b22..pull/592314/head))
Merge: [`606e6ddda7cefaf98a87956fe90139e74b54f1ec`](https://github.com/NixOS/nixpkgs/commit/606e6ddda7cefaf98a87956fe90139e74b54f1ec)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45331561142/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l5vq5zl4ph5fjdik9xc3hwc8gk16220v-quint-0.34.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vk77iv9mxgsl5xjyvdgd7kryq49zd4lf-quint-0.34.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/80k96sa5q44yhzy4idpm96cj306vn5q3-quint-0.34.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- quint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- quint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- quint
