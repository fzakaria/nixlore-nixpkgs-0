From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jujutsu: 0.34.0 -> 0.35.0
Date: Thu, 06 Nov 2025 06:52:17 +0000
Message-ID: <459016.c3495372608@nixpkgs.nixlore.dev>
In-Reply-To: <459016@nixpkgs.nixlore.dev>
References: <459016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459016#issuecomment-3495372608
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459016`
Commit: [`0cc5e16a2dda10dc4b1f6bbd516fe35765202944`](https://github.com/NixOS/nixpkgs/commit/0cc5e16a2dda10dc4b1f6bbd516fe35765202944) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0cc5e16a2dda10dc4b1f6bbd516fe35765202944..pull/459016/head))
Merge: [`37b6b93bcc45a9536c4576ba608586ef245d48df`](https://github.com/NixOS/nixpkgs/commit/37b6b93bcc45a9536c4576ba608586ef245d48df)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19126439712

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459016-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1akh8w0ykhixlbgykhmrkzr6zs2h1bva-ctags-lsp-0.8.1 \
  /nix/store/imbc1cm09sfs972grk3mb1r10sg6pkra-jj-fzf-0.33.0 \
  /nix/store/vlsvr15wvh9336dnq8jj55j77lf8nh1d-jujutsu-0.35.0 \
  /nix/store/f6sgc6p8f8iplcz8a42w3bizsd6k8ly5-lazyjj-0.6.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459016-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5l96phnnrb0xkmkxdqmnz5wbdi2kbfwz-ctags-lsp-0.8.1 \
  /nix/store/cadl7d904a5jk6v28m1pvb1hm929xkp1-jj-fzf-0.33.0 \
  /nix/store/ifqm3f3477wm56shssh6ppwsps3v9brp-jujutsu-0.35.0 \
  /nix/store/d67jxvrrxwh2iyy9rrj5ipmhm48652bc-lazyjj-0.6.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459016-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/f68p4hfs9jjzwknz75vgwr3fc8hnq0gz-ctags-lsp-0.8.1 \
  /nix/store/42bvqx92g0lklddg0n81nvxf61d655nv-jj-fzf-0.33.0 \
  /nix/store/89dbc3v33w2dk7yjc46jspfhz1crjp83-jujutsu-0.35.0 \
  /nix/store/hdnbz0ymixjnwvsyl5z5agn30w5xzi51-lazyjj-0.6.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459016-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6p37zizdcclqdvcqc6nmxb1z52902jg3-ctags-lsp-0.8.1 \
  /nix/store/v41x79vpjlraynhq42ybq359wrj72x00-jj-fzf-0.33.0 \
  /nix/store/pjainx51fhddwffsb5chb4wi5x2ywr38-jujutsu-0.35.0 \
  /nix/store/mxi7vv14yvvbq7w4lgbgp69f8xzxy879-lazyjj-0.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- ctags-lsp
- jj-fzf
- jujutsu
- lazyjj

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- ctags-lsp
- jj-fzf
- jujutsu
- lazyjj

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- ctags-lsp
- jj-fzf
- jujutsu
- lazyjj

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- ctags-lsp
- jj-fzf
- jujutsu
- lazyjj
