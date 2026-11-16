From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-panel: 0.12.3 -> 0.12.4
Date: Mon, 16 Nov 2026 22:13:57 +0000
Message-ID: <588461.c6930976864@nixpkgs.nixlore.dev>
In-Reply-To: <588461@nixpkgs.nixlore.dev>
References: <588461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588461#issuecomment-6930976864
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588461`
Commit: [`6c0231f8ad7fc8e709485506b7961f251cc633a3`](https://github.com/NixOS/nixpkgs/commit/6c0231f8ad7fc8e709485506b7961f251cc633a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c0231f8ad7fc8e709485506b7961f251cc633a3..pull/588461/head))
Merge: [`3aa995cc961175b7fbe11bcb266fe67b19d4e843`](https://github.com/NixOS/nixpkgs/commit/3aa995cc961175b7fbe11bcb266fe67b19d4e843)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43967589861/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jw02cklfpkdwdj5w4fsprgfp3zjnavyf-nwg-panel-0.12.4 \
  /nix/store/3i4v5g25dkgrib3pbca20m7mwk1v8yir-nwg-panel-0.12.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1pbnlrrqg7cna6p5yrg2vmcj02yziyl7-nwg-panel-0.12.4-dist \
  /nix/store/4fddvnvm5plfj4p77j3wakgyzlf3dns9-nwg-panel-0.12.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nwg-panel

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nwg-panel
