From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mieru: 3.36.0 -> 3.40.0
Date: Fri, 23 Oct 2026 01:18:49 +0000
Message-ID: <560390.c6355058892@nixpkgs.nixlore.dev>
In-Reply-To: <560390@nixpkgs.nixlore.dev>
References: <560390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560390#issuecomment-6355058892
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 560390`
Commit: [`a66fc687581e237e1aa892c61ee9587e18bfc499`](https://github.com/NixOS/nixpkgs/commit/a66fc687581e237e1aa892c61ee9587e18bfc499) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a66fc687581e237e1aa892c61ee9587e18bfc499..pull/560390/head))
Merge: [`a9fd1124165863464a0991ac86dfb1de2b419aa4`](https://github.com/NixOS/nixpkgs/commit/a9fd1124165863464a0991ac86dfb1de2b419aa4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39882703154/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/idg9s4x1zbgjwzl5l4afb257fngw2il1-mieru-3.38.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d15zd0m7x4zcg1iibd9lgf9qmxsl25a6-mieru-3.38.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mieru

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mieru

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mieru
