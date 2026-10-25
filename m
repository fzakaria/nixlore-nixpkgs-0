From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apptainer-overriden-nixos: 1.5.4 -> 1.5.5
Date: Sun, 25 Oct 2026 00:04:36 +0000
Message-ID: <577512.c6391198181@nixpkgs.nixlore.dev>
In-Reply-To: <577512@nixpkgs.nixlore.dev>
References: <577512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577512#issuecomment-6391198181
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577512`
Commit: [`289ae7d67427253f8453cf06ead8ebf7c9bad90a`](https://github.com/NixOS/nixpkgs/commit/289ae7d67427253f8453cf06ead8ebf7c9bad90a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/289ae7d67427253f8453cf06ead8ebf7c9bad90a..pull/577512/head))
Merge: [`e0b5398a91e905ca6db36c8fa06352888116fba6`](https://github.com/NixOS/nixpkgs/commit/e0b5398a91e905ca6db36c8fa06352888116fba6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40144601780/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rn8kqr9gmpb0pyala5ry9wq79pskcwrx-apptainer-1.5.5 \
  /nix/store/s67i6cxf19x87fm10sa80r2ws3vq3pp5-apptainer-1.5.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zshvaqzw7wq6pisgzmygcj7jr09ah7z8-apptainer-1.5.5 \
  /nix/store/89swvjqr3grirdfpzbp5q5j33h3dbdj2-apptainer-1.5.5
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- apptainer-overriden-nixos
- apptainer

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- apptainer
- apptainer-overriden-nixos
