From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goose-cli: 1.55.0 -> 1.60.1
Date: Fri, 20 Nov 2026 22:25:01 +0000
Message-ID: <590680.c7052090677@nixpkgs.nixlore.dev>
In-Reply-To: <590680@nixpkgs.nixlore.dev>
References: <590680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590680#issuecomment-7052090677
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590680`
Commit: [`f4fa81721eea3144bc5b65a0de522ace0d8832d9`](https://github.com/NixOS/nixpkgs/commit/f4fa81721eea3144bc5b65a0de522ace0d8832d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4fa81721eea3144bc5b65a0de522ace0d8832d9..pull/590680/head))
Merge: [`3aa11a36684a4ca9e7ac9d034dc73ba904030545`](https://github.com/NixOS/nixpkgs/commit/3aa11a36684a4ca9e7ac9d034dc73ba904030545)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44822544622/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a6v34gqqrhyrji820xrcfswkfqvsb1jm-goose-cli-1.60.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w0i2zfmdysbrfwlg9hhd1bhsx7zsrjkq-goose-cli-1.60.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lflar8w9gj4hvayw2iam98kvrlpz478p-goose-cli-1.60.1
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- goose-desktop

  :white_check_mark: 1 package built:

- goose-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- goose-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- goose-cli
