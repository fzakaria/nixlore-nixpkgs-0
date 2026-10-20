From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halo: 2.26.1 -> 2.27.0
Date: Tue, 20 Oct 2026 09:01:36 +0000
Message-ID: <573968.c6287382752@nixpkgs.nixlore.dev>
In-Reply-To: <573968@nixpkgs.nixlore.dev>
References: <573968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573968#issuecomment-6287382752
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573968`
Commit: [`ff2f5154de42cd0a13ffc3ceb5d4a89dcbb780e0`](https://github.com/NixOS/nixpkgs/commit/ff2f5154de42cd0a13ffc3ceb5d4a89dcbb780e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff2f5154de42cd0a13ffc3ceb5d4a89dcbb780e0..pull/573968/head))
Merge: [`817f9b6cdd338d7aa3cc5f9f22233db0e029b0e6`](https://github.com/NixOS/nixpkgs/commit/817f9b6cdd338d7aa3cc5f9f22233db0e029b0e6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39394843930/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9pvvf4ip2hj6iy09a7155lcb642p4xrp-halo-2.27.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/917wiy468w2ac7awbpf7nywjjzawm3xy-halo-2.27.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- halo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- halo

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
