From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: 4.148.0 -> 4.151.1
Date: Mon, 19 Oct 2026 22:36:50 +0000
Message-ID: <575527.c6278890420@nixpkgs.nixlore.dev>
In-Reply-To: <575527@nixpkgs.nixlore.dev>
References: <575527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575527#issuecomment-6278890420
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ebb873b`](https://github.com/Defelo/nixpkgs-review-gha/commit/ebb873b555f990c1b2fc62003aaa9a218712efac))

Command: `nixpkgs-review pr 575527`
Commit: [`3d4f36ac6aec3a2570cec0e84fb5b8b5b496a959`](https://github.com/NixOS/nixpkgs/commit/3d4f36ac6aec3a2570cec0e84fb5b8b5b496a959) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d4f36ac6aec3a2570cec0e84fb5b8b5b496a959..pull/575527/head))
Merge: [`0e5a3f5d635fd87a8c4910c8c281ef318f8fd13f`](https://github.com/NixOS/nixpkgs/commit/0e5a3f5d635fd87a8c4910c8c281ef318f8fd13f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39333976165/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sxy8z19dcr0x6i53xgyns66mdsjhjag5-wrangler-4.151.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jkyzq27wivq9smc88xq3m4903bzklhrb-wrangler-4.151.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ymbr4689fa43ph07c4wb1dv048f8vazy-wrangler-4.151.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wrangler

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wrangler

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wrangler
