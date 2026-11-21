From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bibiman: 0.19.5 -> 0.19.6
Date: Sat, 21 Nov 2026 22:37:00 +0000
Message-ID: <591233.c7070305922@nixpkgs.nixlore.dev>
In-Reply-To: <591233@nixpkgs.nixlore.dev>
References: <591233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591233#issuecomment-7070305922
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591233`
Commit: [`2ef7b64aafdee238846e0b32c9c6256336b8002e`](https://github.com/NixOS/nixpkgs/commit/2ef7b64aafdee238846e0b32c9c6256336b8002e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2ef7b64aafdee238846e0b32c9c6256336b8002e..pull/591233/head))
Merge: [`c981eddc362a57b65841f3989d68fcee234f5a2b`](https://github.com/NixOS/nixpkgs/commit/c981eddc362a57b65841f3989d68fcee234f5a2b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44956641875/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ipc4w9000dvcbniv86jn4mpna1vrn1ac-bibiman-0.15.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c6hjdmz2f3sdx2sag9hyyw9g9a5vi8ix-bibiman-0.15.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bibiman

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bibiman

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- bibiman
