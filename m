From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad-testing-small: 10.0-2026-10-07 -> 10.0-2026-11-01
Date: Mon, 02 Nov 2026 10:44:00 +0000
Message-ID: <576029.c6575160290@nixpkgs.nixlore.dev>
In-Reply-To: <576029@nixpkgs.nixlore.dev>
References: <576029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576029#issuecomment-6575160290
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 576029`
Commit: [`2673d8bc0b13440aeead32cc2967652103596aa6`](https://github.com/NixOS/nixpkgs/commit/2673d8bc0b13440aeead32cc2967652103596aa6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2673d8bc0b13440aeead32cc2967652103596aa6..pull/576029/head))
Merge: [`b89dd13ad3645540451c7c30fc0437069e54281e`](https://github.com/NixOS/nixpkgs/commit/b89dd13ad3645540451c7c30fc0437069e54281e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41423413289/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l63hh02vr7kki72igmd80j7z0q5gx30f-kicad-testing-10.0-2026-11-01 \
  /nix/store/h8ms3vzd1inxi9ndkm3fv4c95zcykprm-kicad-testing-small-10.0-2026-11-01
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gl97zyjhl3v76nc280kjmh3jmqb6ym94-kicad-testing-small-10.0-2026-11-01 \
  /nix/store/2rpirqwg8fdr0vc9c8maldcvy08hl32l-kicad-testing-10.0-2026-11-01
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
