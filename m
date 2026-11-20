From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clever-tools: 5.4.0 -> 5.5.0
Date: Fri, 20 Nov 2026 21:47:54 +0000
Message-ID: <590670.c7051415363@nixpkgs.nixlore.dev>
In-Reply-To: <590670@nixpkgs.nixlore.dev>
References: <590670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590670#issuecomment-7051415363
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590670`
Commit: [`fd1a2bb00eaefb3d4a598347b35cca37e1eabf5c`](https://github.com/NixOS/nixpkgs/commit/fd1a2bb00eaefb3d4a598347b35cca37e1eabf5c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd1a2bb00eaefb3d4a598347b35cca37e1eabf5c..pull/590670/head))
Merge: [`4942d4ad962977ede317f5ac1731bc7fe27fcd1e`](https://github.com/NixOS/nixpkgs/commit/4942d4ad962977ede317f5ac1731bc7fe27fcd1e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44822639902/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1zmxsj2mdmgq92jaawcijzjprs983njj-clever-tools-5.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vx0dinngzznhpxxvfyzi5qhzwgi1b26b-clever-tools-5.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3si3nra0rz75ai97ahad8b1ikf4hvlbs-clever-tools-5.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clever-tools

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clever-tools

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- clever-tools
