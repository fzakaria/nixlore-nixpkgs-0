From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rusty-psn: 0.6.0 -> 0.7.1
Date: Mon, 02 Nov 2026 09:59:21 +0000
Message-ID: <576076.c6574263709@nixpkgs.nixlore.dev>
In-Reply-To: <576076@nixpkgs.nixlore.dev>
References: <576076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576076#issuecomment-6574263709
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 576076`
Commit: [`1d19221a96e73013e078602275824fdf3eb97100`](https://github.com/NixOS/nixpkgs/commit/1d19221a96e73013e078602275824fdf3eb97100) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d19221a96e73013e078602275824fdf3eb97100..pull/576076/head))
Merge: [`8604f4a194ca7099aafd365cea31f976382645dd`](https://github.com/NixOS/nixpkgs/commit/8604f4a194ca7099aafd365cea31f976382645dd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41423334959/attempts/1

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
