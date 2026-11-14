From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rekor-cli: 1.5.4 -> 1.6.1
Date: Sat, 14 Nov 2026 23:50:40 +0000
Message-ID: <588234.c6886145667@nixpkgs.nixlore.dev>
In-Reply-To: <588234@nixpkgs.nixlore.dev>
References: <588234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588234#issuecomment-6886145667
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588234`
Commit: [`df4940f7005f69c0f421e3cf6083fcaaf21ea0f5`](https://github.com/NixOS/nixpkgs/commit/df4940f7005f69c0f421e3cf6083fcaaf21ea0f5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df4940f7005f69c0f421e3cf6083fcaaf21ea0f5..pull/588234/head))
Merge: [`78bdb256743e9442b00aa20c873f1cd153178f6b`](https://github.com/NixOS/nixpkgs/commit/78bdb256743e9442b00aa20c873f1cd153178f6b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43653861556/attempts/1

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
