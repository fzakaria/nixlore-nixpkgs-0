From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jsonrpc-base: 2.2.0 -> 2.3.0
Date: Sun, 06 Dec 2026 10:43:17 +0000
Message-ID: <598257.c7456063652@nixpkgs.nixlore.dev>
In-Reply-To: <598257@nixpkgs.nixlore.dev>
References: <598257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598257#issuecomment-7456063652
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 598257`
Commit: [`124de08835030855e3161d58f1bce4065a272ae7`](https://github.com/NixOS/nixpkgs/commit/124de08835030855e3161d58f1bce4065a272ae7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/124de08835030855e3161d58f1bce4065a272ae7..pull/598257/head))
Merge: [`ed060fc01763729fbe0f92fac7ce5ab4c4703060`](https://github.com/NixOS/nixpkgs/commit/ed060fc01763729fbe0f92fac7ce5ab4c4703060)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47639503319/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mz88dda28jp9z2pyrr23ndvpfnwkpc68-python3.13-jsonrpc-websocket-3.2.1-dist \
  /nix/store/mxvsk6a72w961h69w0aknczms6zb8ci5-python3.14-jsonrpc-base-2.3.0 \
  /nix/store/za8yvlicwinimbamcwbvy1hw9hwqch07-python3.13-jsonrpc-base-2.3.0-dist \
  /nix/store/cf8agclcnby09w7293kvag8ajjsby31r-python3.13-jsonrpc-websocket-3.2.1 \
  /nix/store/qzsjj8689jmw88b44n8nrm17mhy0y8w3-python3.13-jsonrpc-base-2.3.0 \
  /nix/store/sgfflrxg2zcs8v6n4zf2q6rgls80a8qa-python3.14-jsonrpc-websocket-3.2.1-dist \
  /nix/store/wpgy71i1k8sx7arkmxdfcj287bay907y-python3.14-jsonrpc-base-2.3.0-dist \
  /nix/store/lc20qfgq9vbsd3ly680k6lmp9y71zj74-python3.14-jsonrpc-websocket-3.2.1
```
---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python313Packages.jsonrpc-async
- python313Packages.pykodi
- python314Packages.jsonrpc-async
- python314Packages.pykodi

  :white_check_mark: 4 packages built:

- python313Packages.jsonrpc-base
- python313Packages.jsonrpc-websocket
- python314Packages.jsonrpc-base
- python314Packages.jsonrpc-websocket
