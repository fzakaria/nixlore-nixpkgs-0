From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-mcp: 3.4.0 -> 3.4.1
Date: Fri, 20 Nov 2026 20:54:40 +0000
Message-ID: <590826.c7050385237@nixpkgs.nixlore.dev>
In-Reply-To: <590826@nixpkgs.nixlore.dev>
References: <590826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590826#issuecomment-7050385237
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590826`
Commit: [`90efb99daac13393adc5b19584ecf28cc17174e5`](https://github.com/NixOS/nixpkgs/commit/90efb99daac13393adc5b19584ecf28cc17174e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90efb99daac13393adc5b19584ecf28cc17174e5..pull/590826/head))
Merge: [`9bc43a41e3c4883877595ac84f50541bd92eb9d9`](https://github.com/NixOS/nixpkgs/commit/9bc43a41e3c4883877595ac84f50541bd92eb9d9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44813549164/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mglayzh5hy5rd5xqq9dji3z5a2rk90l2-forgejo-mcp-3.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v9mmw8jdhsd8rqid14xw1f4al303imxf-forgejo-mcp-3.4.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q0f6zs2q9d2bv0bnwrks1m4zvhhvmq9d-forgejo-mcp-3.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- forgejo-mcp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- forgejo-mcp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- forgejo-mcp
