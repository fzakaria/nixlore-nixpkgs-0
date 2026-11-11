From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad-testing: 10.0-2026-11-02 -> 10.0-2026-11-20
Date: Wed, 11 Nov 2026 12:19:06 +0000
Message-ID: <584968.c6795608393@nixpkgs.nixlore.dev>
In-Reply-To: <584968@nixpkgs.nixlore.dev>
References: <584968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584968#issuecomment-6795608393
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584968`
Commit: [`abcb99813dc67a1519c4de77f6921857b71998e8`](https://github.com/NixOS/nixpkgs/commit/abcb99813dc67a1519c4de77f6921857b71998e8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/abcb99813dc67a1519c4de77f6921857b71998e8..pull/584968/head))
Merge: [`a9454f0712d0b86eeaabb7db7184733868c5c7bf`](https://github.com/NixOS/nixpkgs/commit/a9454f0712d0b86eeaabb7db7184733868c5c7bf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43012117477/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lfrpmzi04iwiz3igk7rkxzchxxgy7ns1-kicad-testing-small-10.0-2026-11-04 \
  /nix/store/768zr5clg2j8p6whwmjdrkapr9ahfsim-kicad-testing-10.0-2026-11-04
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8vjn5jccs2rk97nypdz4rl59h8n3hy4c-kicad-testing-small-10.0-2026-11-04 \
  /nix/store/823jpbixajmb2p63lqf6gsyk14bkpg35-kicad-testing-10.0-2026-11-04
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- kicad-testing-small
- kicad-testing

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- kicad-testing-small
- kicad-testing
