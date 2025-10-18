From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetchMinimal: 2.53.0 -> 2.54.0
Date: Sat, 18 Oct 2025 10:36:10 +0000
Message-ID: <453146.c3418197473@nixpkgs.nixlore.dev>
In-Reply-To: <453146@nixpkgs.nixlore.dev>
References: <453146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453146#issuecomment-3418197473
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453146`
Commit: [`acf1e9c5967dcc915cf03f7cff6b5b2527d8cbc6`](https://github.com/NixOS/nixpkgs/commit/acf1e9c5967dcc915cf03f7cff6b5b2527d8cbc6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/acf1e9c5967dcc915cf03f7cff6b5b2527d8cbc6..pull/453146/head))
Merge: [`859ebcb0997b372247fb2cc51d102db72c65f698`](https://github.com/NixOS/nixpkgs/commit/859ebcb0997b372247fb2cc51d102db72c65f698)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18614407693

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453146-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/aks1q2adn79cby34bwq3mzyfznq62ki3-fastfetch-2.54.0 \
  /nix/store/yi1q6fv84w53xmdjflyd98wlr972f7zf-fastfetch-2.54.0-man \
  /nix/store/6n6q5ql87rq5xq1svcnjya5mhyxk5ggb-fastfetch-2.54.0 \
  /nix/store/l7y7x33q763g7a4vmhfm87jwp855yvgn-fastfetch-2.54.0-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453146-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/a99l9giph9i58xxlqh3907ahm4p7bar0-fastfetch-2.54.0 \
  /nix/store/smldi68lsqzw2n9kw18wsbzgzy3n3xv9-fastfetch-2.54.0-man \
  /nix/store/3dakd3bwg01hw42s6gkn0x2y46n65gw4-fastfetch-2.54.0 \
  /nix/store/888qrgl8rzxy0zjz3dwsps7cx36vwqml-fastfetch-2.54.0-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453146-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0w02hzdggizp3p4py19jar5p2vmvf43v-fastfetch-2.54.0 \
  /nix/store/7m4gqbvwxfl6df9xdw7g9gibchzrbviz-fastfetch-2.54.0-man \
  /nix/store/nkz84gnhqb2y2l4dlspnbn5yq8812y2l-fastfetch-2.54.0 \
  /nix/store/mip871512g13qh8w3jfqfn0bv44n215r-fastfetch-2.54.0-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453146-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vvw50xhfyv87806mlnldbiyjs9znc2j8-fastfetch-2.54.0 \
  /nix/store/rm20aypna92ndhm02ypwrhr5k0zc8fq9-fastfetch-2.54.0-man \
  /nix/store/msq3ivi58as0m3sajy43vqff9x0b51x0-fastfetch-2.54.0 \
  /nix/store/cgzfzjd08qih681rg0h1q9cd8na4jx4b-fastfetch-2.54.0-man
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
