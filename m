From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headsetcontrol: 4.1.0 -> 4.2.0
Date: Sun, 25 Oct 2026 02:37:08 +0000
Message-ID: <576620.c6392533456@nixpkgs.nixlore.dev>
In-Reply-To: <576620@nixpkgs.nixlore.dev>
References: <576620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576620#issuecomment-6392533456
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576620`
Commit: [`afba46c8a9f64ccb61005e63f47741bff060e637`](https://github.com/NixOS/nixpkgs/commit/afba46c8a9f64ccb61005e63f47741bff060e637) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/afba46c8a9f64ccb61005e63f47741bff060e637..pull/576620/head))
Merge: [`36116e59f4e345e86a7f54934576c1077d20f499`](https://github.com/NixOS/nixpkgs/commit/36116e59f4e345e86a7f54934576c1077d20f499)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40154746653/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5b61xbn2kb7qnx6qvs5h0gxf52y6j5fw-headsetcontrol-4.2.0 \
  /nix/store/zc5m6k6rggpx329fa170laaxznqbnrqg-headset-charge-indicator-2021-08-15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5iz8b7nk6wix7lz6vhsvvr9rdqz68h7p-headsetcontrol-4.2.0 \
  /nix/store/0jv64rq0fbzmkhcdln45nhg410klamz7-headset-charge-indicator-2021-08-15
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h9hb26b3bvq3rj2bvcmkx20hz2s6nbn4-headsetcontrol-4.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- headsetcontrol
- headset-charge-indicator

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- headsetcontrol
- headset-charge-indicator

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- headsetcontrol
