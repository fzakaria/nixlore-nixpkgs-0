From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rescrobbled: 0.10.0 -> 0.10.1
Date: Tue, 24 Nov 2026 07:24:43 +0000
Message-ID: <591921.c7124962740@nixpkgs.nixlore.dev>
In-Reply-To: <591921@nixpkgs.nixlore.dev>
References: <591921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591921#issuecomment-7124962740
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591921`
Commit: [`f5b2b4b6d84afee307989815d4f54554548adc57`](https://github.com/NixOS/nixpkgs/commit/f5b2b4b6d84afee307989815d4f54554548adc57) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f5b2b4b6d84afee307989815d4f54554548adc57..pull/591921/head))
Merge: [`9d0a3b8affa24cb7f71e3e07da232d243f597213`](https://github.com/NixOS/nixpkgs/commit/9d0a3b8affa24cb7f71e3e07da232d243f597213)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45346916983/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/km9mv7i42ngdpn4dfpw7qv0jw5yqpm9a-rescrobbled-0.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/naak2kq876jfhnz80rjlaf7q8xahqlfx-rescrobbled-0.10.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jy511cvs2dv1irjs0ygp8rgqgg3y1y7h-rescrobbled-0.10.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rescrobbled

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rescrobbled

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rescrobbled
