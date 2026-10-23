From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-cloud: 1.25.0 -> 1.46.0
Date: Fri, 23 Oct 2026 07:53:22 +0000
Message-ID: <554916.c6360211588@nixpkgs.nixlore.dev>
In-Reply-To: <554916@nixpkgs.nixlore.dev>
References: <554916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554916#issuecomment-6360211588
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554916`
Commit: [`52d623e6f4d06a78eddbb5e01afdb2d3a257439a`](https://github.com/NixOS/nixpkgs/commit/52d623e6f4d06a78eddbb5e01afdb2d3a257439a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/52d623e6f4d06a78eddbb5e01afdb2d3a257439a..pull/554916/head))
Merge: [`a78ea2972a5cdb18255b3ea453e657d7696cac61`](https://github.com/NixOS/nixpkgs/commit/a78ea2972a5cdb18255b3ea453e657d7696cac61)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39920246467/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4h6ycjy0cq7lw1i2mklv4845p1anki37-yandex-cloud-1.40.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qxgp2farvza3r5hlab6904gbjafvs4x6-yandex-cloud-1.40.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z00qxizz30ig3hx8h0fh72laa5xmwk21-yandex-cloud-1.40.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yandex-cloud

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yandex-cloud

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- yandex-cloud
