From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tparse: 0.18.0 -> 0.20.0
Date: Fri, 27 Nov 2026 22:49:17 +0000
Message-ID: <594265.c7229644260@nixpkgs.nixlore.dev>
In-Reply-To: <594265@nixpkgs.nixlore.dev>
References: <594265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594265#issuecomment-7229644260
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594265`
Commit: [`6c31bf3a14c4e4b35eca72d3b88c7a9d3d67fb51`](https://github.com/NixOS/nixpkgs/commit/6c31bf3a14c4e4b35eca72d3b88c7a9d3d67fb51) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c31bf3a14c4e4b35eca72d3b88c7a9d3d67fb51..pull/594265/head))
Merge: [`0de9cb37cf7b4eb87127a24ddb1dad543596bcd1`](https://github.com/NixOS/nixpkgs/commit/0de9cb37cf7b4eb87127a24ddb1dad543596bcd1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46077597524/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xy76qbjkih0l7kfj6q0kqcn4c467xi1r-tparse-0.20.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1li2p264qchilp1fvp2332lmbk87x2w6-tparse-0.20.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jy1i73vbpqc7r9fhh7apcji58x6rzd64-tparse-0.20.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tparse

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tparse

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tparse
