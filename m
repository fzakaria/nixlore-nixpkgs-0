From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tscircuit: init at 0.0.3012
Date: Sun, 18 Oct 2026 19:38:33 +0000
Message-ID: <559266.c6254262459@nixpkgs.nixlore.dev>
In-Reply-To: <559266@nixpkgs.nixlore.dev>
References: <559266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559266#issuecomment-6254262459
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 559266`
Commit: [`eed76e6a0d76f846bbb9670fb0fbd3ac956b71c8`](https://github.com/NixOS/nixpkgs/commit/eed76e6a0d76f846bbb9670fb0fbd3ac956b71c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eed76e6a0d76f846bbb9670fb0fbd3ac956b71c8..pull/559266/head))
Merge: [`b8b30979f14afa1f56d12e5078c834769981af54`](https://github.com/NixOS/nixpkgs/commit/b8b30979f14afa1f56d12e5078c834769981af54)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39159060201/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/10q4vnpy2b6gf482p3mrq5v7lblh5ixj-tscircuit-0.0.2883
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q9bpgl9iyma6vkp9kizr4g2nk1f76cml-tscircuit-0.0.2883
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z99flvsyi9gqip4pvm2ba0j0inxj5da0-tscircuit-0.0.2883
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tscircuit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tscircuit

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tscircuit
