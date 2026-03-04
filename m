From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jujutsu: 0.38.0 -> 0.39.0
Date: Wed, 04 Mar 2026 22:54:43 +0000
Message-ID: <496634.c4000817712@nixpkgs.nixlore.dev>
In-Reply-To: <496634@nixpkgs.nixlore.dev>
References: <496634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496634#issuecomment-4000817712
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496634`
Commit: [`fa34ae67342730e3005ba29c4ef650fe770d916c`](https://github.com/NixOS/nixpkgs/commit/fa34ae67342730e3005ba29c4ef650fe770d916c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fa34ae67342730e3005ba29c4ef650fe770d916c..pull/496634/head))
Merge: [`7b23fda7ef620a1d9d738e60f7382c7ef3472864`](https://github.com/NixOS/nixpkgs/commit/7b23fda7ef620a1d9d738e60f7382c7ef3472864)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22692259372

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496634-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/iddixda52b8vkqxc201ljz804d5a7shz-ctags-lsp-0.10.2 \
  /nix/store/9lbwni0cgcgwbn03qm0hwikhysgsrjfa-jj-fzf-0.37.0 \
  /nix/store/cx7aj17w03d9jfybdzq4ckzg5ycndxl8-jj-vine-0.3.6 \
  /nix/store/nqvi8my01ariqxg7iayphr450vrc9v57-jujutsu-0.39.0 \
  /nix/store/akpkmladq009qzsl0ix068vrzanxd348-lazyjj-0.6.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496634-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9bz7h6ik4q9ncfp9smil5l0jfgbvv7aq-ctags-lsp-0.10.2 \
  /nix/store/05l8a7ai5b1ih57rvsd6qhv50468532g-jj-fzf-0.37.0 \
  /nix/store/y0nj28117c2c50b869yww2xpi5zg1bq0-jj-vine-0.3.6 \
  /nix/store/0cyqng124vk7fknibh1ly4s7wj5ylfka-jujutsu-0.39.0 \
  /nix/store/n0rvmb9p103gwapb1l748pmd4iaggv2f-lazyjj-0.6.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-496634-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r9fxz0c3zikfhllhr5gy0744c4sjaggc-ctags-lsp-0.10.2 \
  /nix/store/fwbxmazp870vswq6imsng6bg68ikqy8z-jj-fzf-0.37.0 \
  /nix/store/ijc7igbv382mlh1gjk7p14dmshwkhh13-jj-vine-0.3.6 \
  /nix/store/h9haqq6g1qaxpkx0l618yrqzcxhv9gjs-jujutsu-0.39.0 \
  /nix/store/wl9lrqf3qzwgx2f21s707fibsvkvs8sf-lazyjj-0.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- ctags-lsp
- jj-fzf
- jj-vine
- jujutsu
- lazyjj

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- ctags-lsp
- jj-fzf
- jj-vine
- jujutsu
- lazyjj

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- ctags-lsp
- jj-fzf
- jj-vine
- jujutsu
- lazyjj
