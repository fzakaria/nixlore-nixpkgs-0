From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: 8.12.40 -> 8.12.42
Date: Fri, 23 Oct 2026 22:33:41 +0000
Message-ID: <576689.c6376062331@nixpkgs.nixlore.dev>
In-Reply-To: <576689@nixpkgs.nixlore.dev>
References: <576689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576689#issuecomment-6376062331
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576689`
Commit: [`c12eb7ae8e58c2e285a31559b4a990d68776b290`](https://github.com/NixOS/nixpkgs/commit/c12eb7ae8e58c2e285a31559b4a990d68776b290) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c12eb7ae8e58c2e285a31559b4a990d68776b290..pull/576689/head))
Merge: [`6891341a1248df10a35d294749ab0698b522a7c2`](https://github.com/NixOS/nixpkgs/commit/6891341a1248df10a35d294749ab0698b522a7c2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40033790570/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/96x787f519iwajq5r2zzcq6rs1qhsiwh-1password-8.12.42
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rrj9ikrbwh1spxakz59vdpzlcivcmr5l-1password-8.12.42
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cqiqnkmhqfl57ssnjg0xk4j94lhmy2i8-1password-8.12.42
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- _1password-gui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- _1password-gui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- _1password-gui
