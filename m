From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diylc: 6.2.0 -> 6.10.0
Date: Fri, 23 Oct 2026 07:13:36 +0000
Message-ID: <555509.c6359589497@nixpkgs.nixlore.dev>
In-Reply-To: <555509@nixpkgs.nixlore.dev>
References: <555509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555509#issuecomment-6359589497
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 555509`
Commit: [`9c489963d236929601b9bcd8d8850c333a746df8`](https://github.com/NixOS/nixpkgs/commit/9c489963d236929601b9bcd8d8850c333a746df8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c489963d236929601b9bcd8d8850c333a746df8..pull/555509/head))
Merge: [`62cc5f74beede8c9d6a34a72e9b6a6ecfe03ee33`](https://github.com/NixOS/nixpkgs/commit/62cc5f74beede8c9d6a34a72e9b6a6ecfe03ee33)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39916127619/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z0jrvgjprp18ah4qw41i36v9858awsrm-diylc-6.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j7axhghfcrlmrlknsnnal425c5ah20k5-diylc-6.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- diylc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- diylc

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
