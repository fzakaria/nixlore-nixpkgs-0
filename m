From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmi: 2.0.2 -> 2.0.4
Date: Mon, 30 Nov 2026 19:47:42 +0000
Message-ID: <595736.c7289948372@nixpkgs.nixlore.dev>
In-Reply-To: <595736@nixpkgs.nixlore.dev>
References: <595736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595736#issuecomment-7289948372
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595736`
Commit: [`0b735e9308f41954c35290aefff6bf917ee46865`](https://github.com/NixOS/nixpkgs/commit/0b735e9308f41954c35290aefff6bf917ee46865) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0b735e9308f41954c35290aefff6bf917ee46865..pull/595736/head))
Merge: [`bf5cee1805a0cb161eef094c9328b185f4a2a4e1`](https://github.com/NixOS/nixpkgs/commit/bf5cee1805a0cb161eef094c9328b185f4a2a4e1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46496550835/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s7arighvk3p2vnic7pafl6y35rm2hmdj-wasmi-2.0.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dbi81vq5im23z0plhp4q2n0mvmf4gs24-wasmi-2.0.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bq28i2mk911ly8lf9kscp1n9wqwzj3dw-wasmi-2.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wasmi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wasmi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wasmi
