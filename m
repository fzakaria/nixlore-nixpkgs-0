From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mudlet: 4.22.0 -> 5.1.0
Date: Fri, 23 Oct 2026 05:08:15 +0000
Message-ID: <557802.c6357869108@nixpkgs.nixlore.dev>
In-Reply-To: <557802@nixpkgs.nixlore.dev>
References: <557802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557802#issuecomment-6357869108
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557802`
Commit: [`744f4caf314dae0db3fae89f21901dc67c70f6cc`](https://github.com/NixOS/nixpkgs/commit/744f4caf314dae0db3fae89f21901dc67c70f6cc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/744f4caf314dae0db3fae89f21901dc67c70f6cc..pull/557802/head))
Merge: [`4ebdf58732944400ee74197f014e7db6f8d1e95e`](https://github.com/NixOS/nixpkgs/commit/4ebdf58732944400ee74197f014e7db6f8d1e95e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39900907181/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d9cx24rrmccg6ldwv3askpckcsgyqdr2-mudlet-5.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3k2h5jdy0d02bpyillhc778q30j123si-mudlet-5.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6pg27qfma45l2d5hzl643bjcmgixfand-mudlet-5.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mudlet

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mudlet

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mudlet
