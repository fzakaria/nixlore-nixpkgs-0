From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: 4.17.2 -> 4.19.2
Date: Fri, 23 Oct 2026 00:56:57 +0000
Message-ID: <561186.c6354781579@nixpkgs.nixlore.dev>
In-Reply-To: <561186@nixpkgs.nixlore.dev>
References: <561186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561186#issuecomment-6354781579
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561186`
Commit: [`3bd596f2fe0d16eec628a79dfa271c8549d10887`](https://github.com/NixOS/nixpkgs/commit/3bd596f2fe0d16eec628a79dfa271c8549d10887) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3bd596f2fe0d16eec628a79dfa271c8549d10887..pull/561186/head))
Merge: [`3bcb4dbbd9f9812e84453dbcf6a75b035b4dc2d4`](https://github.com/NixOS/nixpkgs/commit/3bcb4dbbd9f9812e84453dbcf6a75b035b4dc2d4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39879856202/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h2p79lx7slb9iifs04rpxkj7lpi6pwkp-turn-rs-4.1.6 \
  /nix/store/inij3yysqjri1a2r5rr0jk76kbpyxwif-coturn-4.18.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/acz2j6is730j0rq94j0mxc2rnaxfq591-coturn-4.18.0 \
  /nix/store/vby37sprp4krfqncxm1hf4cr5fkqw82m-turn-rs-4.1.6
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- coturn
- turn-rs

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- coturn
- turn-rs

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
