From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperion-ng: 2.1.1 -> 2.2.1
Date: Sat, 24 Oct 2026 21:58:20 +0000
Message-ID: <540977.c6390042658@nixpkgs.nixlore.dev>
In-Reply-To: <540977@nixpkgs.nixlore.dev>
References: <540977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540977#issuecomment-6390042658
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 540977 --eval local`
Commit: [`29472c31e709214a8d44253b7809da87e45ee219`](https://github.com/NixOS/nixpkgs/commit/29472c31e709214a8d44253b7809da87e45ee219) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29472c31e709214a8d44253b7809da87e45ee219..pull/540977/head))
Merge: [`b45bbce50cce9afe3a11304cbb3ee967cc75c545`](https://github.com/NixOS/nixpkgs/commit/b45bbce50cce9afe3a11304cbb3ee967cc75c545)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40135222952/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ixv5widym2a8680vczxb09fni05dl4d6-hyperion.ng-2.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z57ras8bc8wl4gvhwkdmy81w2jqvssp3-hyperion.ng-2.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hyperion-ng

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hyperion-ng
