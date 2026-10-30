From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.doclang: 0.7.3 -> 0.8.0
Date: Fri, 30 Oct 2026 11:38:52 +0000
Message-ID: <579475.c6521724950@nixpkgs.nixlore.dev>
In-Reply-To: <579475@nixpkgs.nixlore.dev>
References: <579475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579475#issuecomment-6521724950
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579475`
Commit: [`2915f9a2fa933e8cb6977d3c26185bb236cbb1f5`](https://github.com/NixOS/nixpkgs/commit/2915f9a2fa933e8cb6977d3c26185bb236cbb1f5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2915f9a2fa933e8cb6977d3c26185bb236cbb1f5..pull/579475/head))
Merge: [`c4fc87f477ae69ce0b95db1706f7a5f24a5f8dba`](https://github.com/NixOS/nixpkgs/commit/c4fc87f477ae69ce0b95db1706f7a5f24a5f8dba)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41033796238/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j9llwjs95nx5ilbh6z8wa4qij5xa3818-python3.13-doclang-0.8.0 \
  /nix/store/zk13s9f1gbqiff2ax3wqsx195xi1vjr1-python3.14-doclang-0.8.0-dist \
  /nix/store/hj0ra98gh1bm0ri4ck5wdjwld2x590nx-python3.13-doclang-0.8.0-dist \
  /nix/store/9ijxrf4vcai4jhdax3jz571xsdxb7dk0-python3.14-doclang-0.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k2d65zlf4hpf960xjj0s4fdfg39v37z4-python3.13-doclang-0.8.0-dist \
  /nix/store/xgy22jk8qx8d7f75l0r4gppmq7ksy04l-python3.14-doclang-0.8.0-dist \
  /nix/store/fvh0hss4syqjk87h3wqq1w0dm45826h0-python3.13-doclang-0.8.0 \
  /nix/store/byj7jycd9709chqv73g4rb1w95yza3n4-python3.14-doclang-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/56gdw829jv8y2zdfx8f05vpkjbk623xs-python3.14-doclang-0.8.0 \
  /nix/store/s845k42gz43n92r80lx0irp9nkaz6qqa-python3.13-doclang-0.8.0-dist \
  /nix/store/yqpr0bvwbw7apim0sfagjpk0xpqd98al-python3.13-doclang-0.8.0 \
  /nix/store/81xwil093nylc84jg8xf18avw0qi130j-python3.14-doclang-0.8.0-dist
```
---
### `x86_64-linux`

  :x: 24 packages failed to build:

- python313Packages.deepsearch-toolkit
- docling
- python313Packages.docling
- python313Packages.docling-ibm-models
- docling-serve
- python313Packages.docling-core
- python313Packages.docling-parse
- python313Packages.docling-mcp
- python313Packages.docling-slim
- python313Packages.docling-jobkit
- python313Packages.docling-serve
- python314Packages.deepsearch-toolkit
- python314Packages.docling
- python314Packages.docling-core
- python314Packages.docling-ibm-models
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-parse
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-node-parser-docling

  :white_check_mark: 2 packages built:

- python313Packages.doclang
- python314Packages.doclang

---
### `aarch64-linux`

  :x: 24 packages failed to build:

- python313Packages.deepsearch-toolkit
- python313Packages.docling
- python313Packages.docling-core
- python313Packages.docling-ibm-models
- docling
- docling-serve
- python313Packages.docling-parse
- python313Packages.docling-mcp
- python313Packages.docling-slim
- python313Packages.docling-jobkit
- python313Packages.docling-serve
- python314Packages.deepsearch-toolkit
- python314Packages.docling
- python314Packages.docling-core
- python314Packages.docling-ibm-models
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-parse
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-node-parser-docling

  :white_check_mark: 2 packages built:

- python313Packages.doclang
- python314Packages.doclang

---
### `aarch64-darwin` (sandbox = true)

  :x: 21 packages failed to build:

- docling
- python313Packages.deepsearch-toolkit
- python313Packages.docling
- python313Packages.docling-core
- python313Packages.docling-ibm-models
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-parse
- python313Packages.docling-slim
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-docling
- python314Packages.deepsearch-toolkit
- python314Packages.docling
- python314Packages.docling-core
- python314Packages.docling-ibm-models
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-parse
- python314Packages.docling-slim
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-readers-docling

  :white_check_mark: 2 packages built:

- python313Packages.doclang
- python314Packages.doclang
