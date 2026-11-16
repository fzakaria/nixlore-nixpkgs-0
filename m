From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unciv: 4.22.17 -> 5.0.0
Date: Mon, 16 Nov 2026 22:50:21 +0000
Message-ID: <588989.c6931756096@nixpkgs.nixlore.dev>
In-Reply-To: <588989@nixpkgs.nixlore.dev>
References: <588989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588989#issuecomment-6931756096
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588989`
Commit: [`a85eeebcb407c6e4211ca555f25dff7e5c4149dd`](https://github.com/NixOS/nixpkgs/commit/a85eeebcb407c6e4211ca555f25dff7e5c4149dd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a85eeebcb407c6e4211ca555f25dff7e5c4149dd..pull/588989/head))
Merge: [`f300f68bd3c00abcf08fc51104ba9554c4d7cb65`](https://github.com/NixOS/nixpkgs/commit/f300f68bd3c00abcf08fc51104ba9554c4d7cb65)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43971390840/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bp0a34hh23mrgkmafcq4k2v98j5jzwak-unciv-5.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ban761vh2d4v93dw18z316q78ipqzs2h-unciv-5.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7if4xp6px371yd03wd9i82hav1k8pwf6-unciv-5.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- unciv

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- unciv

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- unciv
