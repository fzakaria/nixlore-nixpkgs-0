From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rusty-psn-gui: 0.6.0 -> 0.7.1
Date: Mon, 02 Nov 2026 09:59:18 +0000
Message-ID: <576077.c6574262546@nixpkgs.nixlore.dev>
In-Reply-To: <576077@nixpkgs.nixlore.dev>
References: <576077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576077#issuecomment-6574262546
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 576077`
Commit: [`48c5f27b3112f0c9a1ae19cddef6711462288d0c`](https://github.com/NixOS/nixpkgs/commit/48c5f27b3112f0c9a1ae19cddef6711462288d0c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/48c5f27b3112f0c9a1ae19cddef6711462288d0c..pull/576077/head))
Merge: [`6682c370701f3d809f6cee36d48668da61818d6e`](https://github.com/NixOS/nixpkgs/commit/6682c370701f3d809f6cee36d48668da61818d6e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41423249201/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x6p0g7l0fg9304lz6f8bxvhqlr0vrlh1-rusty-psn-0.7.1 \
  /nix/store/xrrzfrrdw5zc9rlpbkyqzh4v43q3gds5-rusty-psn-0.7.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- rusty-psn
- rusty-psn-gui

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
