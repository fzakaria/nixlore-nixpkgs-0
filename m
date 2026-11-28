From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] augustus-go: 0.14.38 -> 0.14.57
Date: Sat, 28 Nov 2026 03:02:45 +0000
Message-ID: <594404.c7232757637@nixpkgs.nixlore.dev>
In-Reply-To: <594404@nixpkgs.nixlore.dev>
References: <594404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594404#issuecomment-7232757637
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594404`
Commit: [`189ec60b4fe0c0f63a95cdd1b3a5f9394f78fbf5`](https://github.com/NixOS/nixpkgs/commit/189ec60b4fe0c0f63a95cdd1b3a5f9394f78fbf5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/189ec60b4fe0c0f63a95cdd1b3a5f9394f78fbf5..pull/594404/head))
Merge: [`39371d18621e4b92fd9a594411a54de5c5c018d3`](https://github.com/NixOS/nixpkgs/commit/39371d18621e4b92fd9a594411a54de5c5c018d3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46099755839/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2apmm3x3dr6aal902x6fk8ljr0jv29n9-augustus-go-0.14.57
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sgias3yhk1gc7265p2drh0wi0wx400g0-augustus-go-0.14.57
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v7pccsrz2mxl7lqd6swhiw7c4d9k6n4h-augustus-go-0.14.57
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- augustus-go

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- augustus-go

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- augustus-go
