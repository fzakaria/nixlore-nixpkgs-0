From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upx: 5.3.0 -> 5.3.1
Date: Tue, 01 Dec 2026 09:05:01 +0000
Message-ID: <595903.c7306189123@nixpkgs.nixlore.dev>
In-Reply-To: <595903@nixpkgs.nixlore.dev>
References: <595903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595903#issuecomment-7306189123
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6c44435`](https://github.com/Defelo/nixpkgs-review-gha/commit/6c44435108bc2248e80d85effc2071e00292c861))

Command: `nixpkgs-review pr 595903`
Commit: [`0c2235c59cfff166e6d026998785f80cc168b1a2`](https://github.com/NixOS/nixpkgs/commit/0c2235c59cfff166e6d026998785f80cc168b1a2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c2235c59cfff166e6d026998785f80cc168b1a2..pull/595903/head))
Merge: [`4b92e4af79aa2fb54de0399142bedfb1c939cf06`](https://github.com/NixOS/nixpkgs/commit/4b92e4af79aa2fb54de0399142bedfb1c939cf06)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46608146197/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v2db22b1yj84iaqk3wi5a5dlmjk6cwb7-upx-5.3.1 \
  /nix/store/if78vqh5jl57am59pa2jynmnvd9a5l3j-unblob-26.6.4 \
  /nix/store/wj6kzcc5s0yajjgj8sfrsw29hd29fc4k-unblob-26.6.4-dist
```
---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- vlang

  :white_check_mark: 2 packages built:

- unblob
- upx
