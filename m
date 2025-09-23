From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: 2.52.0 -> 2.53.0
Date: Tue, 23 Sep 2025 04:20:47 +0000
Message-ID: <445388.c3322360104@nixpkgs.nixlore.dev>
In-Reply-To: <445388@nixpkgs.nixlore.dev>
References: <445388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445388#issuecomment-3322360104
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445388`
Commit: [`ecd6fbd3bf643f6f17e36d83d3376dd3233da61b`](https://github.com/NixOS/nixpkgs/commit/ecd6fbd3bf643f6f17e36d83d3376dd3233da61b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ecd6fbd3bf643f6f17e36d83d3376dd3233da61b..pull/445388/head))
Merge: [`d579ec100edf7b5a66c97d9957f464cc2b5361fd`](https://github.com/NixOS/nixpkgs/commit/d579ec100edf7b5a66c97d9957f464cc2b5361fd)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17935401538

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-445388-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7jshqjrwwb7sapbwgbf3rv1bnrl51qgs-fastfetch-2.53.0 \
  /nix/store/9briwn6kwd38vp303a50vcdrxk5zcy51-fastfetch-2.53.0-man \
  /nix/store/7ri8kp4gz8gkjd1nq74ndj9avi4nspf2-fastfetch-2.53.0 \
  /nix/store/5cgyh2pimwaam7m34x4fm57dpc2jly57-fastfetch-2.53.0-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-445388-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/98j33mcdjsgvjndzp2d73wfcgimswyyb-fastfetch-2.53.0 \
  /nix/store/blyc0gmlh2klh5wqh07wpavmja13m0dd-fastfetch-2.53.0-man \
  /nix/store/blc1p3dfqyh6rq04jyv4bjmgq28yrf0h-fastfetch-2.53.0 \
  /nix/store/kngg4w1qm8j16zkhdarfhnf3z37dvkym-fastfetch-2.53.0-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-445388-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c6l82jbh317na7yrjsp7gyyhzhikjqjv-fastfetch-2.53.0 \
  /nix/store/n00vcgm17r5di46nifjlji5dvhhjkjig-fastfetch-2.53.0-man \
  /nix/store/a85k8bvwbqjmm048s8mjl8mxk71v9zql-fastfetch-2.53.0 \
  /nix/store/k11nfyn4pd4kjl7y23wd8si845pa0lmp-fastfetch-2.53.0-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-445388-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ak3925rbiqgh2q8qcgd276yvvcn0fkqf-fastfetch-2.53.0 \
  /nix/store/vhqp726gbgsrd5l406c2y3iam2r5jfrf-fastfetch-2.53.0-man \
  /nix/store/rbimjls08i68xf4q6nyz7k2zhwcxvc0s-fastfetch-2.53.0 \
  /nix/store/m6aadc42w66x413np4ly34akpx40m32c-fastfetch-2.53.0-man
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man
