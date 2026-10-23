From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zimfw: 1.20.0 -> 1.20.2
Date: Fri, 23 Oct 2026 10:39:26 +0000
Message-ID: <553479.c6363019138@nixpkgs.nixlore.dev>
In-Reply-To: <553479@nixpkgs.nixlore.dev>
References: <553479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553479#issuecomment-6363019138
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 553479`
Commit: [`b35c099c98a8832dd85b786e7700ad3f63a7d519`](https://github.com/NixOS/nixpkgs/commit/b35c099c98a8832dd85b786e7700ad3f63a7d519) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b35c099c98a8832dd85b786e7700ad3f63a7d519..pull/553479/head))
Merge: [`58e7d0b4adc9dad189319b57ea167d9745ecc77f`](https://github.com/NixOS/nixpkgs/commit/58e7d0b4adc9dad189319b57ea167d9745ecc77f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39938369606/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/409a3qxg02nz622w5zh418wg6wap3lbk-zimfw-1.20.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nzvp4xbpjdkhsrcdvdcll6ay49c7chqy-zimfw-1.20.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nkqiflbrn7y5xadj0jb88l3j4jrh58i1-zimfw-1.20.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zimfw

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zimfw

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zimfw
