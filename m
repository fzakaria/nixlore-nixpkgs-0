From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rekor-server: 1.5.4 -> 1.6.1
Date: Sat, 14 Nov 2026 23:51:07 +0000
Message-ID: <588235.c6886150707@nixpkgs.nixlore.dev>
In-Reply-To: <588235@nixpkgs.nixlore.dev>
References: <588235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588235#issuecomment-6886150707
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588235`
Commit: [`2f85187a267fa8c7b05a299c37eeb32910514931`](https://github.com/NixOS/nixpkgs/commit/2f85187a267fa8c7b05a299c37eeb32910514931) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f85187a267fa8c7b05a299c37eeb32910514931..pull/588235/head))
Merge: [`6793a3c3b1db3c2b547ab02ca1ecbb69989b601e`](https://github.com/NixOS/nixpkgs/commit/6793a3c3b1db3c2b547ab02ca1ecbb69989b601e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43653368713/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zqs3i4ci2sfarws05z1f68cz68gfvpjq-rekor-server-1.6.1 \
  /nix/store/jxm0vh15x7dkilxgw85n8z72v5v85avx-rekor-cli-1.6.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mgzdqvg4vmgbwj9dzikqh4w3lhbrkgni-rekor-server-1.6.1 \
  /nix/store/5r7p0mmrhrr175r6xb4aw1iwfycx2kw0-rekor-cli-1.6.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f8ha6sg7cwwhyw4lnj4b8y95vrhl4q29-rekor-server-1.6.1 \
  /nix/store/f08z2xs11h531r27496fpqnk4r4vjaks-rekor-cli-1.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- rekor-cli
- rekor-server

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- rekor-server
- rekor-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- rekor-cli
- rekor-server
