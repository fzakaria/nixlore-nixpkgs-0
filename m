From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gbsplay: 0.0.102 -> 0.0.103
Date: Mon, 19 Oct 2026 10:59:24 +0000
Message-ID: <575741.c6265636751@nixpkgs.nixlore.dev>
In-Reply-To: <575741@nixpkgs.nixlore.dev>
References: <575741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575741#issuecomment-6265636751
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575741`
Commit: [`f2869db057da998e115c4dc9f5dd9e1bc0456b0f`](https://github.com/NixOS/nixpkgs/commit/f2869db057da998e115c4dc9f5dd9e1bc0456b0f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f2869db057da998e115c4dc9f5dd9e1bc0456b0f..pull/575741/head))
Merge: [`7516358ade60f7d1f0edefa8781d84e85a09a1d1`](https://github.com/NixOS/nixpkgs/commit/7516358ade60f7d1f0edefa8781d84e85a09a1d1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39240931165/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fq5ihqrdydpj5a3baqc0p9jyyjgwqk94-gbsplay-0.0.103
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dlq5274fgmwmkvvgd1kfjhnqm6smz72y-gbsplay-0.0.103
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gbsplay

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gbsplay

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
