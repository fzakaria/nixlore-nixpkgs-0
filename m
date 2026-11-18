From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boring: 0.17.0 -> 0.18.0
Date: Wed, 18 Nov 2026 19:49:08 +0000
Message-ID: <589948.c6989700951@nixpkgs.nixlore.dev>
In-Reply-To: <589948@nixpkgs.nixlore.dev>
References: <589948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589948#issuecomment-6989700951
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589948`
Commit: [`66fe9cbeaebc5c0f9eda15b608fc1e049bae6856`](https://github.com/NixOS/nixpkgs/commit/66fe9cbeaebc5c0f9eda15b608fc1e049bae6856) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/66fe9cbeaebc5c0f9eda15b608fc1e049bae6856..pull/589948/head))
Merge: [`5e31d3582fb7d19b05a0d1a79d664220b50936bc`](https://github.com/NixOS/nixpkgs/commit/5e31d3582fb7d19b05a0d1a79d664220b50936bc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44379104079/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pag8d58h61dm0mdbngmjnip88jfl2irp-boring-0.18.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gfa7hw6avgp6ayciql9bvzccijrqn44c-boring-0.18.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i51qcvjh6vn6l00xwjrdfh0z4416729g-boring-0.18.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- boring

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- boring

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- boring
