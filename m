From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.strictyaml: migrate to pyproject
Date: Sun, 30 Aug 2026 12:22:04 +0000
Message-ID: <557976.c5468654767@nixpkgs.nixlore.dev>
In-Reply-To: <557976@nixpkgs.nixlore.dev>
References: <557976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557976#issuecomment-5468654767
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 557976`
Commit: [`4c96952b343a0feaf3f849901e7f4c896250e032`](https://github.com/NixOS/nixpkgs/commit/4c96952b343a0feaf3f849901e7f4c896250e032) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4c96952b343a0feaf3f849901e7f4c896250e032..pull/557976/head))
Merge: [`b59a6ec7ffb2a55435bce014aaef00294dfd2de8`](https://github.com/NixOS/nixpkgs/commit/b59a6ec7ffb2a55435bce014aaef00294dfd2de8)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/33307289959/attempts/1

---
### `x86_64-linux`

  :x: 17 packages failed to build:

- devpi-client
- devpi-server
- python313Packages.clu
- python313Packages.crewai
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python313Packages.devpi-web
- python313Packages.dm-sonnet
- python313Packages.layoutparser
- python313Packages.markitdown
- python313Packages.mlcroissant
- python313Packages.pdfplumber
- python313Packages.tensorflow-datasets
- python313Packages.unstructured-inference
- python314Packages.devpi-ldap
- python314Packages.devpi-server
- python314Packages.devpi-web

  :white_check_mark: 44 packages built:

- adscan
- alpaca
- contact
- convertx
- crewai
- exegol
- jetbrains-mono
- markitdown
- markitdown-mcp
- martian-mono
- meshtastic
- python313Packages.daft
- python313Packages.gftools
- python313Packages.hawkmoth
- python313Packages.meshtastic
- python313Packages.notobuilder
- python313Packages.pandantic
- python313Packages.pandas-stubs
- python313Packages.pandera
- python313Packages.pyiceberg
- python313Packages.storage3
- python313Packages.strictyaml
- python313Packages.supabase
- python314Packages.crewai
- python314Packages.daft
- python314Packages.gftools
- python314Packages.hawkmoth
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.meshtastic
- python314Packages.mlcroissant
- python314Packages.notobuilder
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.pdfplumber
- python314Packages.pyiceberg
- python314Packages.storage3
- python314Packages.strictyaml
- python314Packages.supabase
- python314Packages.unstructured-inference
- retool
- tocpdf
- unstructured-api

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- devpi-client
- devpi-server
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python313Packages.devpi-web
- python314Packages.devpi-ldap
- python314Packages.devpi-server
- python314Packages.devpi-web

  :white_check_mark: 47 packages built:

- adscan
- alpaca
- contact
- convertx
- crewai
- exegol
- jetbrains-mono
- markitdown
- markitdown-mcp
- martian-mono
- meshtastic
- python313Packages.crewai
- python313Packages.daft
- python313Packages.gftools
- python313Packages.hawkmoth
- python313Packages.layoutparser
- python313Packages.markitdown
- python313Packages.meshtastic
- python313Packages.mlcroissant
- python313Packages.notobuilder
- python313Packages.pandantic
- python313Packages.pandas-stubs
- python313Packages.pandera
- python313Packages.pdfplumber
- python313Packages.pyiceberg
- python313Packages.storage3
- python313Packages.strictyaml
- python313Packages.supabase
- python314Packages.crewai
- python314Packages.daft
- python314Packages.gftools
- python314Packages.hawkmoth
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.meshtastic
- python314Packages.mlcroissant
- python314Packages.notobuilder
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.pdfplumber
- python314Packages.pyiceberg
- python314Packages.storage3
- python314Packages.strictyaml
- python314Packages.supabase
- retool
- tocpdf

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 15 packages failed to build:

- devpi-client
- devpi-server
- python313Packages.daft
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python313Packages.devpi-web
- python313Packages.layoutparser
- python313Packages.markitdown
- python313Packages.mlcroissant
- python313Packages.pdfplumber
- python313Packages.unstructured-inference
- python314Packages.daft
- python314Packages.devpi-ldap
- python314Packages.devpi-server
- python314Packages.devpi-web

  :white_check_mark: 33 packages built:

- exegol
- jetbrains-mono
- markitdown
- markitdown-mcp
- martian-mono
- python313Packages.gftools
- python313Packages.hawkmoth
- python313Packages.notobuilder
- python313Packages.pandantic
- python313Packages.pandas-stubs
- python313Packages.pandera
- python313Packages.pyiceberg
- python313Packages.storage3
- python313Packages.strictyaml
- python313Packages.supabase
- python314Packages.gftools
- python314Packages.hawkmoth
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.mlcroissant
- python314Packages.notobuilder
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.pdfplumber
- python314Packages.pyiceberg
- python314Packages.storage3
- python314Packages.strictyaml
- python314Packages.supabase
- python314Packages.unstructured-inference
- retool
- tocpdf
- unstructured-api
