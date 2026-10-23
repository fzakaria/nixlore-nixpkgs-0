From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c2patool: 0.27.4 -> 0.27.22
Date: Fri, 23 Oct 2026 12:19:37 +0000
Message-ID: <552244.c6364715993@nixpkgs.nixlore.dev>
In-Reply-To: <552244@nixpkgs.nixlore.dev>
References: <552244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552244#issuecomment-6364715993
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 552244`
Commit: [`dc7704e739a1a663b4f413618dc7285fa9436315`](https://github.com/NixOS/nixpkgs/commit/dc7704e739a1a663b4f413618dc7285fa9436315) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc7704e739a1a663b4f413618dc7285fa9436315..pull/552244/head))
Merge: [`897d5dba9372d46f52d1a55237e871699cab1c2f`](https://github.com/NixOS/nixpkgs/commit/897d5dba9372d46f52d1a55237e871699cab1c2f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39950223137/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l8f007yb3s479z57m2q58fk2a3hw2fq6-c2patool-0.27.22
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3x08ad859zagrkvh0ik2m6k9i6gc8q6z-c2patool-0.27.22
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- c2patool

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- c2patool

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- c2patool
