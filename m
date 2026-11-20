From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkit: 0.34.2 -> 0.35.1
Date: Fri, 20 Nov 2026 20:24:24 +0000
Message-ID: <590980.c7049789996@nixpkgs.nixlore.dev>
In-Reply-To: <590980@nixpkgs.nixlore.dev>
References: <590980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590980#issuecomment-7049789996
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590980`
Commit: [`9d32513ad69933d6a7c7f492f4c16d173514a5fb`](https://github.com/NixOS/nixpkgs/commit/9d32513ad69933d6a7c7f492f4c16d173514a5fb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9d32513ad69933d6a7c7f492f4c16d173514a5fb..pull/590980/head))
Merge: [`d9dcdc9795beec83f6313a3b3a69c5f1f74ac39b`](https://github.com/NixOS/nixpkgs/commit/d9dcdc9795beec83f6313a3b3a69c5f1f74ac39b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44810185596/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jcxv4ny62jc40qpyxxc0k9jfwy5vzlb4-nerdctl-2.4.2 \
  /nix/store/xa4sxdmn4ai6c0rlkg5jzm7xfmvc7vfz-buildkit-0.35.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cqrp7llciz3ydn4y0wqqgyz3vmgnbbhb-nerdctl-2.4.2 \
  /nix/store/7niq779mcn0s00555hncmbpv1di8z0ic-buildkit-0.35.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6wa8il48kcjpsvka7n9fddqgnzv6df03-buildkit-0.35.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- buildkit
- nerdctl

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- buildkit
- nerdctl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- buildkit
