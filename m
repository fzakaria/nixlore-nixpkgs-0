From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-rook-ceph: 0.9.6 -> 0.10.0
Date: Fri, 20 Nov 2026 21:29:38 +0000
Message-ID: <589250.c7051074037@nixpkgs.nixlore.dev>
In-Reply-To: <589250@nixpkgs.nixlore.dev>
References: <589250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589250#issuecomment-7051074037
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 589250`
Commit: [`867f810292a8e31fb2834fff73a57240107c982e`](https://github.com/NixOS/nixpkgs/commit/867f810292a8e31fb2834fff73a57240107c982e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/867f810292a8e31fb2834fff73a57240107c982e..pull/589250/head))
Merge: [`0045c9687950418af6d5a206a243c6f67b44743e`](https://github.com/NixOS/nixpkgs/commit/0045c9687950418af6d5a206a243c6f67b44743e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44819123259/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jm61mdxfcg1hf09224dl5argbgkazqyq-kubectl-rook-ceph-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yv3wvvgiz82n75db6fmx75b8083bbgkz-kubectl-rook-ceph-0.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c2pwvpwja39qql5163j1alfz8pl9s4am-kubectl-rook-ceph-0.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubectl-rook-ceph

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubectl-rook-ceph

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kubectl-rook-ceph
