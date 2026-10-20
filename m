From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gede: 2.22.1 -> 2.23.1
Date: Tue, 20 Oct 2026 15:03:27 +0000
Message-ID: <572938.c6293994670@nixpkgs.nixlore.dev>
In-Reply-To: <572938@nixpkgs.nixlore.dev>
References: <572938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572938#issuecomment-6293994670
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572938`
Commit: [`5454fb6a7824f6273c551123d0e1697e8ebcb993`](https://github.com/NixOS/nixpkgs/commit/5454fb6a7824f6273c551123d0e1697e8ebcb993) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5454fb6a7824f6273c551123d0e1697e8ebcb993..pull/572938/head))
Merge: [`e2e7a9db432902c56a468799fa5825e4a1dbfb17`](https://github.com/NixOS/nixpkgs/commit/e2e7a9db432902c56a468799fa5825e4a1dbfb17)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39444201483/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/chsnm0a9bqh3ypkn4cg5c2vvsv8lsqb2-gede-2.23.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5nrmlr2dgdxqylhv75j3f80gmlnija0a-gede-2.23.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gede

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gede

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
