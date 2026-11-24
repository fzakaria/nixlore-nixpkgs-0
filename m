From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melonds: 1.1-unstable-2026-11-04 -> 1.1-unstable-2026-11-22
Date: Tue, 24 Nov 2026 22:15:37 +0000
Message-ID: <592420.c7146006858@nixpkgs.nixlore.dev>
In-Reply-To: <592420@nixpkgs.nixlore.dev>
References: <592420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592420#issuecomment-7146006858
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592420`
Commit: [`d39b68484ffe5de8788158dacac297241f35c6d6`](https://github.com/NixOS/nixpkgs/commit/d39b68484ffe5de8788158dacac297241f35c6d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d39b68484ffe5de8788158dacac297241f35c6d6..pull/592420/head))
Merge: [`49cc124b0b67001dbbc183ee696875e8ffab3a43`](https://github.com/NixOS/nixpkgs/commit/49cc124b0b67001dbbc183ee696875e8ffab3a43)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45497187623/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lyqgwqyyas5y5hvnbcagawls9lr4h6yd-melonds-1.1-unstable-2026-11-22
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cyisxvza2xqgw9kw9kbm5k6zl95zlvgh-melonds-1.1-unstable-2026-11-22
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3m4q8xl16lcwiars0jxb5ms3xqmscbbk-melonds-1.1-unstable-2026-11-22
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- melonds

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- melonds

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- melonds
