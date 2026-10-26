From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliyun-cli: 3.5.1 -> 3.5.2
Date: Mon, 26 Oct 2026 04:12:47 +0000
Message-ID: <562361.c6408054324@nixpkgs.nixlore.dev>
In-Reply-To: <562361@nixpkgs.nixlore.dev>
References: <562361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562361#issuecomment-6408054324
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562361`
Commit: [`860474df7f7344e9a1ddfb6da2c10ddbee30c483`](https://github.com/NixOS/nixpkgs/commit/860474df7f7344e9a1ddfb6da2c10ddbee30c483) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/860474df7f7344e9a1ddfb6da2c10ddbee30c483..pull/562361/head))
Merge: [`43538b8e9d8c4909f8391872f37f7b5af1e3693a`](https://github.com/NixOS/nixpkgs/commit/43538b8e9d8c4909f8391872f37f7b5af1e3693a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40267286670/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cri91z2gbnmczhv3rd954zsybxsvfclc-aliyun-cli-3.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1wkirg5cnr2d60fxrpfh1qq71z5i23l6-aliyun-cli-3.5.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fdfqz4x5dd4gldq5zxlw897pmzr38k5i-aliyun-cli-3.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aliyun-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aliyun-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- aliyun-cli
