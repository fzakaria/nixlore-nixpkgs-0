From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zimfw: 1.20.2 -> 1.21.1
Date: Wed, 11 Nov 2026 10:27:20 +0000
Message-ID: <586607.c6793376854@nixpkgs.nixlore.dev>
In-Reply-To: <586607@nixpkgs.nixlore.dev>
References: <586607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586607#issuecomment-6793376854
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586607`
Commit: [`0b4f80c94d3c5ae88c1dbe7f9f04e09ebec6f7b5`](https://github.com/NixOS/nixpkgs/commit/0b4f80c94d3c5ae88c1dbe7f9f04e09ebec6f7b5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0b4f80c94d3c5ae88c1dbe7f9f04e09ebec6f7b5..pull/586607/head))
Merge: [`09088060af65f94dd9efc7ebda5c141e48e6779f`](https://github.com/NixOS/nixpkgs/commit/09088060af65f94dd9efc7ebda5c141e48e6779f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43002893540/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hr66z93hrviz4lq9liww2jmxbg888k3f-zimfw-1.21.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8k9bdab7b1j5i8gc6s71q0hqm51dcd7q-zimfw-1.21.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gh1sfn1d47q5n8iw5ppi1mnwn6nr7g6b-zimfw-1.21.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zimfw

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zimfw

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zimfw
