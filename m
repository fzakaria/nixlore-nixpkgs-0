From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbuffer: 20260926 -> 20261024
Date: Mon, 02 Nov 2026 09:55:53 +0000
Message-ID: <571680.c6574193607@nixpkgs.nixlore.dev>
In-Reply-To: <571680@nixpkgs.nixlore.dev>
References: <571680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571680#issuecomment-6574193607
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 571680`
Commit: [`26d050b6130df5041ae267cb1197199d2b762825`](https://github.com/NixOS/nixpkgs/commit/26d050b6130df5041ae267cb1197199d2b762825) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/26d050b6130df5041ae267cb1197199d2b762825..pull/571680/head))
Merge: [`912ddf9238d55ce9d00799162c22695c96e7e09f`](https://github.com/NixOS/nixpkgs/commit/912ddf9238d55ce9d00799162c22695c96e7e09f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41423918479/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dn96icncqbizby2rxh6sr4d0qii0rzvn-test-mbuffer \
  /nix/store/02ka8mydhb7czvsc88rchfykg2x0h31d-mbuffer-20261024-man \
  /nix/store/cnvwj4yi0pfb3k38slgrhmsf97cz23g8-sanoid-2.3.0 \
  /nix/store/lb9c95pkm7zfaizh6557q4481dpbnj02-mbuffer-20261024 \
  /nix/store/2h7p3nvi5l3pjyxmwcqpcqpvya7l7jiz-btrbk-0.32.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r3255wj0201axpqicbly4avb9b95i0f9-test-mbuffer \
  /nix/store/gyzfxf7l4ddfbmxi5nz1r28gdbp3jyly-mbuffer-20261024 \
  /nix/store/q3s68jn994y4v66h66nzjxbf5qfr918r-mbuffer-20261024-man \
  /nix/store/n9isygr71hf6i37abfx9p0fl2sfwvz59-sanoid-2.3.0 \
  /nix/store/sif97rhr09b0jhdajpzzlqphxm5xliss-btrbk-0.32.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bxll4hzlim6jnn0864h8hl8c9dmy2x38-mbuffer-20261024 \
  /nix/store/fzpd1dkb7rdn7332bc8rq64yn3q4qy3h-mbuffer-20261024-man
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- mbuffer
- btrbk
- sanoid
- tests.cross.mbuffer

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- mbuffer
- tests.cross.mbuffer
- sanoid
- btrbk

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mbuffer
