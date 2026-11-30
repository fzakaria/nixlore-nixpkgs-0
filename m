From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pi-acp: 0.0.34 -> 0.0.35
Date: Mon, 30 Nov 2026 09:13:46 +0000
Message-ID: <595407.c7273915426@nixpkgs.nixlore.dev>
In-Reply-To: <595407@nixpkgs.nixlore.dev>
References: <595407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595407#issuecomment-7273915426
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595407`
Commit: [`ade02cca07d101f0657a878b796d99e42b8236af`](https://github.com/NixOS/nixpkgs/commit/ade02cca07d101f0657a878b796d99e42b8236af) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ade02cca07d101f0657a878b796d99e42b8236af..pull/595407/head))
Merge: [`6f373f8f58b505e1322857d6c653cbe9ed650c76`](https://github.com/NixOS/nixpkgs/commit/6f373f8f58b505e1322857d6c653cbe9ed650c76)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46386348075/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6q1nvg1nhbjf4dxvg4r9s9krmayvnwcj-pi-acp-0.0.35
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j28468x8jps8x3pdl9qyk7hj46a6zy1d-pi-acp-0.0.35
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nclaw3bn3l8dsbwrwqq0y9hwlqmwhzkx-pi-acp-0.0.35
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pi-acp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pi-acp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pi-acp
