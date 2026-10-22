From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geoarrow-c: 0.3.1 -> 0.4.0
Date: Thu, 22 Oct 2026 10:28:29 +0000
Message-ID: <568257.c6338547116@nixpkgs.nixlore.dev>
In-Reply-To: <568257@nixpkgs.nixlore.dev>
References: <568257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568257#issuecomment-6338547116
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568257`
Commit: [`cb264cd9c004b4409669d807d6d649670a02c3a7`](https://github.com/NixOS/nixpkgs/commit/cb264cd9c004b4409669d807d6d649670a02c3a7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cb264cd9c004b4409669d807d6d649670a02c3a7..pull/568257/head))
Merge: [`ebdc9adb832b1cae8acaf89e35528752e044e87c`](https://github.com/NixOS/nixpkgs/commit/ebdc9adb832b1cae8acaf89e35528752e044e87c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39666957885/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i43g6i33jfrhm3ghv5l16zszjzj9395b-python3.13-geoarrow-c-0.4.0 \
  /nix/store/hvq1c9l1dfcrakmmlzn8gy5775jdxixd-python3.13-geoarrow-c-0.4.0-dist \
  /nix/store/kshpaga1ia9bn4q1v6j2algg1s7dawsi-python3.14-geoarrow-c-0.4.0-dist \
  /nix/store/3l72an8rivp3c4bhsaqq6x42j683xp9l-python3.14-geoarrow-c-0.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b0k94cvkcjm8izjjq5vsdimgfayjpxld-python3.13-geoarrow-c-0.4.0 \
  /nix/store/lqckcd7bybak0f0l6wzq1q1s02b367ng-python3.14-markitdown-0.1.8-dist \
  /nix/store/2k321r5xji90vrv8fpdyfhx4wn2rk6fs-python3.14-markitdown-0.1.8 \
  /nix/store/7y3fnq5vw9q98qz9qd77kvywinn8wi99-python3.13-geoarrow-c-0.4.0-dist \
  /nix/store/c9ghjl7j5vx6hpc9184k0n3ffcsi6pn8-python3.14-geoarrow-c-0.4.0-dist \
  /nix/store/yf26mg33j9gmrc93fsxm3nz388k4hw8k-python3.14-markitdown-0.1.8 \
  /nix/store/fb7mzd46azv7iggmzhqnskaw5i4z2l61-python3.14-geoarrow-c-0.4.0 \
  /nix/store/l08hw6qgry0x5aipndwvw299aaj33zbc-python3.13-markitdown-0.1.8-dist \
  /nix/store/cghwpjdd0j00n59kzk7bg4s8acmwa2g8-python3.13-markitdown-0.1.8 \
  /nix/store/spqp3v0vbbb66j4gr7a5llbdhhvjxfll-python3.14-markitdown-0.1.8-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0q6mk4xs9w57igzq0yhfavyqimn88fak-python3.13-geoarrow-c-0.4.0 \
  /nix/store/na0yrmapgy8g44pbb3wl5jjrqri3k2kr-python3.14-geoarrow-c-0.4.0-dist \
  /nix/store/ijgh685knnykli93mp4dfsr48r7589l9-python3.14-geoarrow-c-0.4.0 \
  /nix/store/99bbg3i8ldrgp2v59d4f2g34hb87r1qg-python3.13-geoarrow-c-0.4.0-dist
```
---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- adscan
- crewai
- python313Packages.crewai
- python314Packages.crewai

  :x: 42 packages failed to build:

- aclpubcheck
- contact
- exegol
- markitdown
- markitdown-mcp
- meshtastic
- pandera
- alpaca
- python313Packages.clu
- python313Packages.dm-sonnet
- python313Packages.geoarrow-pyarrow
- python313Packages.daft
- python313Packages.markitdown
- python313Packages.meshtastic
- python313Packages.mlcroissant
- python313Packages.pandantic
- python313Packages.pandas-stubs
- python313Packages.pandera
- python313Packages.pdfplumber
- python313Packages.pyiceberg
- python313Packages.storage3
- python313Packages.layoutparser
- python313Packages.tensorflow-datasets
- python313Packages.supabase
- python313Packages.unstructured-inference
- convertx
- python314Packages.geoarrow-pyarrow
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.meshtastic
- python314Packages.daft
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.pdfplumber
- python314Packages.pyiceberg
- python314Packages.storage3
- python314Packages.supabase
- python314Packages.unstructured-inference
- tocpdf
- python314Packages.mlcroissant
- python314Packages.pandantic
- unstructured-api

  :white_check_mark: 2 packages built:

- python313Packages.geoarrow-c
- python314Packages.geoarrow-c

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- adscan
- crewai
- python313Packages.crewai
- python314Packages.crewai

  :x: 33 packages failed to build:

- aclpubcheck
- contact
- exegol
- markitdown-mcp
- meshtastic
- pandera
- alpaca
- python313Packages.geoarrow-pyarrow
- python313Packages.layoutparser
- python313Packages.meshtastic
- python313Packages.mlcroissant
- python313Packages.pandantic
- python313Packages.pandas-stubs
- python313Packages.daft
- python313Packages.pandera
- python313Packages.pyiceberg
- python313Packages.storage3
- python313Packages.supabase
- python313Packages.pdfplumber
- python314Packages.geoarrow-pyarrow
- python314Packages.daft
- python314Packages.meshtastic
- python314Packages.mlcroissant
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.pdfplumber
- python314Packages.pyiceberg
- python314Packages.storage3
- python314Packages.supabase
- python314Packages.layoutparser
- convertx
- tocpdf

  :white_check_mark: 5 packages built:

- markitdown
- python313Packages.geoarrow-c
- python313Packages.markitdown
- python314Packages.geoarrow-c
- python314Packages.markitdown

---
### `aarch64-darwin` (sandbox = true)

  :x: 33 packages failed to build:

- aclpubcheck
- exegol
- markitdown
- markitdown-mcp
- pandera
- python313Packages.daft
- python313Packages.geoarrow-pyarrow
- python313Packages.layoutparser
- python313Packages.markitdown
- python313Packages.mlcroissant
- python313Packages.pandantic
- python313Packages.pandas-stubs
- python313Packages.pandera
- python313Packages.pdfplumber
- python313Packages.pyiceberg
- python313Packages.storage3
- python313Packages.supabase
- python313Packages.unstructured-inference
- python314Packages.daft
- python314Packages.geoarrow-pyarrow
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.mlcroissant
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.pdfplumber
- python314Packages.pyiceberg
- python314Packages.storage3
- python314Packages.supabase
- python314Packages.unstructured-inference
- tocpdf
- unstructured-api

  :white_check_mark: 2 packages built:

- python313Packages.geoarrow-c
- python314Packages.geoarrow-c
