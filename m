From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.table: 1.17.19 -> 1.19.1
Date: Fri, 30 Oct 2026 11:35:17 +0000
Message-ID: <559641.c6521663844@nixpkgs.nixlore.dev>
In-Reply-To: <559641@nixpkgs.nixlore.dev>
References: <559641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559641#issuecomment-6521663844
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 559641`
Commit: [`91e5e85366550b11c8e6a05d92750b2def5bc86d`](https://github.com/NixOS/nixpkgs/commit/91e5e85366550b11c8e6a05d92750b2def5bc86d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/91e5e85366550b11c8e6a05d92750b2def5bc86d..pull/559641/head))
Merge: [`62b7ed150ff01049b7ac99aad1d5a3b9c3feb010`](https://github.com/NixOS/nixpkgs/commit/62b7ed150ff01049b7ac99aad1d5a3b9c3feb010)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41048854056/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/283mr3fj8421v3id6vci8wsbgqfg76jc-ibus-table-chinese-1.8.14 \
  /nix/store/rpqhklzxganzpshjlg3ig5kki63w4z71-ibus-table-others-1.3.22 \
  /nix/store/1gd10ywzs19j2m2kn7fa62dw1ffq0svw-ibus-table-1.18.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i5ayn2q4sfv6m06khfsl7libn1b8193k-ibus-table-chinese-1.8.14 \
  /nix/store/80bd921d8z2qm8km206pgbv4f6wx2953-ibus-table-1.18.1 \
  /nix/store/789br76cf5ycjmkiaj8504azqa1bd8la-ibus-table-others-1.3.22
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ibus-engines.table
- ibus-engines.table-others
- ibus-engines.table-chinese

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- ibus-engines.table
- ibus-engines.table-chinese
- ibus-engines.table-others
