From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblognorm: 2.1.0 -> 2.1.1
Date: Fri, 23 Oct 2026 00:22:23 +0000
Message-ID: <561279.c6354329691@nixpkgs.nixlore.dev>
In-Reply-To: <561279@nixpkgs.nixlore.dev>
References: <561279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561279#issuecomment-6354329691
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561279`
Commit: [`b1a2b7c8aabe69dc4d196ae0649094640f9339a9`](https://github.com/NixOS/nixpkgs/commit/b1a2b7c8aabe69dc4d196ae0649094640f9339a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b1a2b7c8aabe69dc4d196ae0649094640f9339a9..pull/561279/head))
Merge: [`bc05985c65cf674e71fb36e4223979bafba06400`](https://github.com/NixOS/nixpkgs/commit/bc05985c65cf674e71fb36e4223979bafba06400)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39876070170/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1vx5kk09fzigggrvhhpxilb80bl2nn8d-rsyslog-8.2608.0 \
  /nix/store/hrh5nl345dd90d5ld3r95fjv1pqmi7cz-liblognorm-2.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p88hxb11n5rv77vim0371cfym1s32fyk-liblognorm-2.1.1 \
  /nix/store/yvcwxcikpbrs88fzpy3vgw18lf7f0kj0-rsyslog-8.2608.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6hryfzpkw9lqiax95nnwkl73sg7rlnka-liblognorm-2.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- liblognorm
- rsyslog

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- liblognorm
- rsyslog

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- liblognorm
