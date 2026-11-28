From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencloud: 9.1.0 -> 9.2.0
Date: Sat, 28 Nov 2026 03:36:33 +0000
Message-ID: <594357.c7233212806@nixpkgs.nixlore.dev>
In-Reply-To: <594357@nixpkgs.nixlore.dev>
References: <594357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594357#issuecomment-7233212806
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594357`
Commit: [`b0d06a5e991eba35fa685a3968687de0b4751a40`](https://github.com/NixOS/nixpkgs/commit/b0d06a5e991eba35fa685a3968687de0b4751a40) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b0d06a5e991eba35fa685a3968687de0b4751a40..pull/594357/head))
Merge: [`6d98cb3662eae070f5aab80de919c71675c786fd`](https://github.com/NixOS/nixpkgs/commit/6d98cb3662eae070f5aab80de919c71675c786fd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46101659197/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vzchhm6vsnvp6iva1jh7555cfizcv7n7-opencloud-idp-web-9.2.0 \
  /nix/store/xlkzqd2lji3z7hhhdwqwnxk7b2cab6jd-opencloud-9.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/21lwivlvrzgqp06539wrnmq8dyxz64hp-opencloud-idp-web-9.2.0 \
  /nix/store/c5vbvylnxq2hmij6jsd50i1h9kdw9gjp-opencloud-9.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ypb0mh44mpgivwixnvivny7ca05qr151-opencloud-9.2.0 \
  /nix/store/s7znldrdpchjcs4mxfqsiygnwmmpd7pw-opencloud-idp-web-9.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- tests.pnpm.opencloud.idp-web
- opencloud

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- tests.pnpm.opencloud.idp-web
- opencloud

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- opencloud
- tests.pnpm.opencloud.idp-web
