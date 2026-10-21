From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-tailscale-exporter: 0.7.0 -> 0.7.1
Date: Wed, 21 Oct 2026 09:33:08 +0000
Message-ID: <570127.c6312742237@nixpkgs.nixlore.dev>
In-Reply-To: <570127@nixpkgs.nixlore.dev>
References: <570127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570127#issuecomment-6312742237
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570127`
Commit: [`afbc05555d0cf0c040cdcf30750cf26e738053a9`](https://github.com/NixOS/nixpkgs/commit/afbc05555d0cf0c040cdcf30750cf26e738053a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/afbc05555d0cf0c040cdcf30750cf26e738053a9..pull/570127/head))
Merge: [`352bd0b14fed32f54cd3973811d0c3b753bd176b`](https://github.com/NixOS/nixpkgs/commit/352bd0b14fed32f54cd3973811d0c3b753bd176b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39576477466/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1sqbnnfwlfd3nnl7kgzis28d1l3arcc4-tailscale-exporter-0.7.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k3lmah4v58xxd2xpvmzqwdrvnk8frk9l-tailscale-exporter-0.7.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h695bqz86ckc3262jng8sichyg4m9jk1-tailscale-exporter-0.7.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-tailscale-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-tailscale-exporter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- prometheus-tailscale-exporter
