From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-hurl: 1.7.0 -> 1.8.0
Date: Mon, 19 Oct 2026 23:02:14 +0000
Message-ID: <575485.c6279249323@nixpkgs.nixlore.dev>
In-Reply-To: <575485@nixpkgs.nixlore.dev>
References: <575485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575485#issuecomment-6279249323
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575485`
Commit: [`3d97482d1510e8046b20f2db2754964bb9651c0f`](https://github.com/NixOS/nixpkgs/commit/3d97482d1510e8046b20f2db2754964bb9651c0f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d97482d1510e8046b20f2db2754964bb9651c0f..pull/575485/head))
Merge: [`9ae897bdbea626bb1b22e0ffc65d6841a6417406`](https://github.com/NixOS/nixpkgs/commit/9ae897bdbea626bb1b22e0ffc65d6841a6417406)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39336326570/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sqdkjk6y173wp5rgw2vs9b4vfkaa13j9-python3.14-tree-sitter-hurl-1.8.0-dist \
  /nix/store/nzgj69lracq0b6m1yyf9pbpigr7bh8fp-python3.13-tree-sitter-hurl-1.8.0-dist \
  /nix/store/4i13cn8fpgh2ys6ji75lmwv6iszrrsxq-tree-sitter-hurl-1.8.0 \
  /nix/store/mpl2im88zhi53ymr9sa1b71i4qpz9x5l-steelix-0-unstable-2026-09-30 \
  /nix/store/76fx39pjw6mw1blrmghqwc8aqvf891p7-python3.13-tree-sitter-hurl-1.8.0 \
  /nix/store/p53fpplqxvrf1ck5s3hjwr56j9ajwz0m-diffsitter-0.8.4 \
  /nix/store/z7qc0nf3c0j94i9lqcn72s6gd9ynz8dq-helix-25.07.1 \
  /nix/store/95pld4yrqynibnz8ycjh0d8mx84rhk1k-evil-helix-20250915 \
  /nix/store/kqz860z33r1667s724gm50d87qazp6dx-python3.14-tree-sitter-hurl-1.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a8rhkvqvd64p8vfmga3pqqmcammqa8c0-python3.14-tree-sitter-hurl-1.8.0 \
  /nix/store/q6h81zy66gyb1zf3vp0ak0nx8fiwvhws-tree-sitter-hurl-1.8.0 \
  /nix/store/x7wszaqf8p9gg7p532ym7ws6rch0j80n-python3.14-tree-sitter-hurl-1.8.0-dist \
  /nix/store/i33npr3a1fvfvnj5n0j140g2slrz4yhq-steelix-0-unstable-2026-09-30 \
  /nix/store/bnqx9kic524jjcsa6gv2qdpls6hkrb33-python3.13-tree-sitter-hurl-1.8.0 \
  /nix/store/zm7n9bqwra3zhw7sa5cdmf59k90q9kj8-python3.13-tree-sitter-hurl-1.8.0-dist \
  /nix/store/jklszzln34ny7r9pzphc2023av6fny2w-diffsitter-0.8.4 \
  /nix/store/y9dd3syi56wavn04y4a6r0h6mmkl1vx9-evil-helix-20250915 \
  /nix/store/v8nqsxmrhxzljg9w8sl6dgayrmmg5hp8-helix-25.07.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yfqrac0ahf1yqp47ip2c8bzc24mw8mif-helix-25.07.1 \
  /nix/store/8crbsbs0ryyidq4bhc2qsn4ziknwwyk5-python3.14-tree-sitter-hurl-1.8.0-dist \
  /nix/store/cj8f9d9v7czjxaf3pg7qgs43d30sdq9y-steelix-0-unstable-2026-09-30 \
  /nix/store/5svw0hlan35vd6s6hg3mc1qlhcd9dnjm-evil-helix-20250915 \
  /nix/store/9f9wghpsay3n69wbljxfg524xwxy6fic-diffsitter-0.8.4 \
  /nix/store/fa2fijs4qj75rl002ins2izc7hhqqw69-python3.13-tree-sitter-hurl-1.8.0-dist \
  /nix/store/1kxqdwkb6bbvbcilf2n7i2h5mva9a0zm-python3.14-tree-sitter-hurl-1.8.0 \
  /nix/store/3dwdpc7r2jrs2l43g39c70nvwzx5519z-tree-sitter-hurl-1.8.0 \
  /nix/store/7zc13qd18xp0n16kxaqr2sipkr4ldir0-python3.13-tree-sitter-hurl-1.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- diffsitter
- helix
- steelix
- tree-sitter-grammars.tree-sitter-hurl
- python314Packages.tree-sitter-grammars.tree-sitter-hurl
- python313Packages.tree-sitter-grammars.tree-sitter-hurl

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-hurl
- python313Packages.tree-sitter-grammars.tree-sitter-hurl
- python314Packages.tree-sitter-grammars.tree-sitter-hurl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-hurl
- python314Packages.tree-sitter-grammars.tree-sitter-hurl
- steelix
- tree-sitter-grammars.tree-sitter-hurl
