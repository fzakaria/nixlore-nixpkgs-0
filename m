From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/river: init, kwm: init at 0.3.0, kwim: init at 0.2.0
Date: Fri, 23 Oct 2026 21:56:13 +0000
Message-ID: <550395.c6375536980@nixpkgs.nixlore.dev>
In-Reply-To: <550395@nixpkgs.nixlore.dev>
References: <550395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550395#issuecomment-6375536980
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 550395`
Commit: [`7f59dc984c7f4f58211782a50b8abda85d548702`](https://github.com/NixOS/nixpkgs/commit/7f59dc984c7f4f58211782a50b8abda85d548702) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f59dc984c7f4f58211782a50b8abda85d548702..pull/550395/head))
Merge: [`cede82bdc26c8a9df50b1e2798e90aac8c3f3950`](https://github.com/NixOS/nixpkgs/commit/cede82bdc26c8a9df50b1e2798e90aac8c3f3950)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40029107403/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r4zvx86y6xc8ml199b7cppzrw85ipcdw-kwm-0.3.0 \
  /nix/store/awzxcv26qnh1n91zm3iimcscwb321myl-kwim-0.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0ai0y72z4walwqs2c278d1j5s688jgfz-kwim-0.2.0 \
  /nix/store/rv8dddvpg149l64vp6xyyp0bpfyvbn5r-kwm-0.3.0
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- tests.nixos-functions.nixos-test
- nixos-install-tools

  :white_check_mark: 2 packages built:

- kwim
- kwm

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- tests.nixos-functions.nixos-test
- nixos-install-tools

  :white_check_mark: 2 packages built:

- kwim
- kwm

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
