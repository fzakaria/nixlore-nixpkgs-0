From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badness: 0.29.1 -> 0.30.0
Date: Tue, 24 Nov 2026 21:13:13 +0000
Message-ID: <592576.c7144638553@nixpkgs.nixlore.dev>
In-Reply-To: <592576@nixpkgs.nixlore.dev>
References: <592576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592576#issuecomment-7144638553
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592576`
Commit: [`e9fbbfe55dd13536ec9154b8889647faaceeef6c`](https://github.com/NixOS/nixpkgs/commit/e9fbbfe55dd13536ec9154b8889647faaceeef6c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e9fbbfe55dd13536ec9154b8889647faaceeef6c..pull/592576/head))
Merge: [`6af25aefd5a1b7b91d02ae203396ad9cc6011e7a`](https://github.com/NixOS/nixpkgs/commit/6af25aefd5a1b7b91d02ae203396ad9cc6011e7a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45485441090/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2rflx4r5qvcbl2ylpjgrd55hkwn6zg87-badness-0.30.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y6y73l7p5v715spfrhg315mhsg662pzn-badness-0.30.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/62c5np5ajhkghygxrkm7wnkdr8lwq4iv-badness-0.30.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- badness

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- badness

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- badness
