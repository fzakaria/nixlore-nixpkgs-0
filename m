From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcomet: 2.21.2 -> 2.23.1
Date: Fri, 30 Oct 2026 10:20:54 +0000
Message-ID: <566798.c6520381396@nixpkgs.nixlore.dev>
In-Reply-To: <566798@nixpkgs.nixlore.dev>
References: <566798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566798#issuecomment-6520381396
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 566798`
Commit: [`292a7aa60b0b77403e79b15884e649c2627686bc`](https://github.com/NixOS/nixpkgs/commit/292a7aa60b0b77403e79b15884e649c2627686bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/292a7aa60b0b77403e79b15884e649c2627686bc..pull/566798/head))
Merge: [`8fe2fe399a3b95581b2eaef9a1263d5db1ab67b0`](https://github.com/NixOS/nixpkgs/commit/8fe2fe399a3b95581b2eaef9a1263d5db1ab67b0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41039778062/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g41z5qgg67qjh2maaj0j4v6h9m2d6jj5-bitcomet-2.23.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bitcomet

---
### `aarch64-linux`

  :x: 1 package failed to build:

- bitcomet
