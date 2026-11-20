From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stratis-cli: 3.9.2 -> 3.9.3
Date: Fri, 20 Nov 2026 20:31:43 +0000
Message-ID: <590941.c7049933580@nixpkgs.nixlore.dev>
In-Reply-To: <590941@nixpkgs.nixlore.dev>
References: <590941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590941#issuecomment-7049933580
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590941`
Commit: [`bb0fb05ede9a9361df7bf33f002c512df49c027d`](https://github.com/NixOS/nixpkgs/commit/bb0fb05ede9a9361df7bf33f002c512df49c027d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bb0fb05ede9a9361df7bf33f002c512df49c027d..pull/590941/head))
Merge: [`001270fa1e7ef96376aba57aa5e279164af78883`](https://github.com/NixOS/nixpkgs/commit/001270fa1e7ef96376aba57aa5e279164af78883)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44810988188/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/876zbz7ypn7jbd16n9s4bm9viaa0fjj8-stratis-cli-3.9.3 \
  /nix/store/ipf3l1yhqydqdkdwfx0vnaj7z5k6s32v-stratis-cli-3.9.3-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2zd16fcm2sllb35lds1v695w3kjb5anh-stratis-cli-3.9.3-dist \
  /nix/store/kca294f5dd165xgk081x6hl8lgzihf5m-stratis-cli-3.9.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vyhrkjf360gmahbf78500vqsi9jw1agq-stratis-cli-3.9.3 \
  /nix/store/x2mg8j9cbmbnzi3qlsk9p1bfzmah7nlh-stratis-cli-3.9.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stratis-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stratis-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- stratis-cli
