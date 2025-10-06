From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-geometric: disable tests that fail on Darwin
Date: Mon, 06 Oct 2025 07:36:27 +0000
Message-ID: <448961.c3370298918@nixpkgs.nixlore.dev>
In-Reply-To: <448961@nixpkgs.nixlore.dev>
References: <448961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448961#issuecomment-3370298918
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 448961`
Commit: `6417b7a0887ca85d3a6a298f11bf0af45a31fc88`

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python312Packages.compressai
- python312Packages.compressai.dist
- python313Packages.compressai
- python313Packages.compressai.dist

  :white_check_mark: 4 packages built:

- python312Packages.torch-geometric
- python312Packages.torch-geometric.dist
- python313Packages.torch-geometric
- python313Packages.torch-geometric.dist

---
### `aarch64-darwin`

  :white_check_mark: 8 packages built:

- python312Packages.compressai
- python312Packages.compressai.dist
- python312Packages.torch-geometric
- python312Packages.torch-geometric.dist
- python313Packages.compressai
- python313Packages.compressai.dist
- python313Packages.torch-geometric
- python313Packages.torch-geometric.dist
