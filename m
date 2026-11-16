From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kimai: 2.70.2 -> 2.72.0
Date: Mon, 16 Nov 2026 22:29:10 +0000
Message-ID: <589021.c6931309673@nixpkgs.nixlore.dev>
In-Reply-To: <589021@nixpkgs.nixlore.dev>
References: <589021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589021#issuecomment-6931309673
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589021`
Commit: [`01e158db430608e061c295602078735a226489fe`](https://github.com/NixOS/nixpkgs/commit/01e158db430608e061c295602078735a226489fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01e158db430608e061c295602078735a226489fe..pull/589021/head))
Merge: [`a7f82baff7803310c4c414db41ef6910d41cb727`](https://github.com/NixOS/nixpkgs/commit/a7f82baff7803310c4c414db41ef6910d41cb727)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43968970131/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vhjncwswnx8jmkpfzjh9ix797anbf0v2-kimai-2.72.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/di5alh0jsahq2r9cn56spcw3lassc94a-kimai-2.72.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/00z8xm4mrgyrj53d7g9ixcvz6b8nwiqx-kimai-2.72.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kimai

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kimai

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kimai
