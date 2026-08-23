From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-vault: 1.3.2 -> 1.3.4
Date: Sun, 23 Aug 2026 01:04:53 +0000
Message-ID: <555464.c5383502412@nixpkgs.nixlore.dev>
In-Reply-To: <555464@nixpkgs.nixlore.dev>
References: <555464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555464#issuecomment-5383502412
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 555464`
Commit: [`e034dacbf0fa3652ebd1e011904af22dc7a47bf2`](https://github.com/NixOS/nixpkgs/commit/e034dacbf0fa3652ebd1e011904af22dc7a47bf2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e034dacbf0fa3652ebd1e011904af22dc7a47bf2..pull/555464/head))
Merge: [`dbc660c547a9439c350dfa70f43452fe8b8d5cde`](https://github.com/NixOS/nixpkgs/commit/dbc660c547a9439c350dfa70f43452fe8b8d5cde)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/32609133970/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5wimarr521fy5k1ksdhix6cdw5h6jhlc-ssh-vault-1.3.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qxs57r9apv4ih9q4m2ccqklf0wpzszgs-ssh-vault-1.3.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lpxdxpvdbrsxd8nkhp8fvsvilcmi81br-ssh-vault-1.3.4
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ssh-vault

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ssh-vault

---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 1 package built:

- ssh-vault
