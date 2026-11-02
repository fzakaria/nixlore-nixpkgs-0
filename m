From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ketch: 0.18.1 -> 0.21.0
Date: Mon, 02 Nov 2026 09:47:57 +0000
Message-ID: <576267.c6574042509@nixpkgs.nixlore.dev>
In-Reply-To: <576267@nixpkgs.nixlore.dev>
References: <576267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576267#issuecomment-6574042509
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 576267`
Commit: [`589b3f7e8b444bcdb4a2a4cfd5b9bff2dbee701b`](https://github.com/NixOS/nixpkgs/commit/589b3f7e8b444bcdb4a2a4cfd5b9bff2dbee701b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/589b3f7e8b444bcdb4a2a4cfd5b9bff2dbee701b..pull/576267/head))
Merge: [`2fccc8e35908e801be545f67bd90b44313669552`](https://github.com/NixOS/nixpkgs/commit/2fccc8e35908e801be545f67bd90b44313669552)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41422924306/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xakk3b6690p1sw3jg0v345n9j9f0h2d3-ketch-0.20.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/73mh3ixbzr81dx51abyzy1873p8syc4d-ketch-0.20.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ketch

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ketch

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ketch
