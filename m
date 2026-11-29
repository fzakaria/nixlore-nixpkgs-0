From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biome: 2.6.8 -> 2.6.10
Date: Sun, 29 Nov 2026 06:44:50 +0000
Message-ID: <594874.c7252043299@nixpkgs.nixlore.dev>
In-Reply-To: <594874@nixpkgs.nixlore.dev>
References: <594874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594874#issuecomment-7252043299
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594874`
Commit: [`492b9a5f1bba165b8bf595757033a415db7ee79f`](https://github.com/NixOS/nixpkgs/commit/492b9a5f1bba165b8bf595757033a415db7ee79f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/492b9a5f1bba165b8bf595757033a415db7ee79f..pull/594874/head))
Merge: [`042dcfc15501f226a747acb1be95b1f8c75a754b`](https://github.com/NixOS/nixpkgs/commit/042dcfc15501f226a747acb1be95b1f8c75a754b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46230059770/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6b03b9fvd9z1inkfaf0xipdrzbvb33p4-vscode-extension-biomejs-biome-2026.8.190716 \
  /nix/store/s624sx1g6wzldrjxz225h88j780g2w4y-biome-2.6.9
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- biome
- vscode-extensions.biomejs.biome
- commafeed
- silverfort-client

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- biome
- vscode-extensions.biomejs.biome
- silverfort-client

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- silverfort-client

  :white_check_mark: 2 packages built:

- biome
- vscode-extensions.biomejs.biome
