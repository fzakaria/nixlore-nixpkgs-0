From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaniko: 1.25.20 -> 1.25.22
Date: Thu, 12 Nov 2026 15:32:09 +0000
Message-ID: <586690.c6827968141@nixpkgs.nixlore.dev>
In-Reply-To: <586690@nixpkgs.nixlore.dev>
References: <586690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586690#issuecomment-6827968141
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586690`
Commit: [`045bf8574d3f85b1eb528a98e1efde062b770a03`](https://github.com/NixOS/nixpkgs/commit/045bf8574d3f85b1eb528a98e1efde062b770a03) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/045bf8574d3f85b1eb528a98e1efde062b770a03..pull/586690/head))
Merge: [`ddf48dfebe49ac2a79c0ec87fefab0355fd5199f`](https://github.com/NixOS/nixpkgs/commit/ddf48dfebe49ac2a79c0ec87fefab0355fd5199f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43248187028/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hhb9v4p0iq8q6n1l276lvfwgdrgp4xp1-kaniko-1.25.22
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8r2gggdbxdg7hcwdv9az68s75wnp4ni1-kaniko-1.25.22
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kaniko

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kaniko
