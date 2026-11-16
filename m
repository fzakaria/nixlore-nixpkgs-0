From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snappymail: 2.38.2 -> 3.1.4
Date: Mon, 16 Nov 2026 22:35:03 +0000
Message-ID: <589007.c6931439163@nixpkgs.nixlore.dev>
In-Reply-To: <589007@nixpkgs.nixlore.dev>
References: <589007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589007#issuecomment-6931439163
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589007`
Commit: [`9b5ed15a4edd822cb0c6c68132320cc3a4ae8fc0`](https://github.com/NixOS/nixpkgs/commit/9b5ed15a4edd822cb0c6c68132320cc3a4ae8fc0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9b5ed15a4edd822cb0c6c68132320cc3a4ae8fc0..pull/589007/head))
Merge: [`b5e1f8e699eaffc572adf2b9559627d04c10a5ba`](https://github.com/NixOS/nixpkgs/commit/b5e1f8e699eaffc572adf2b9559627d04c10a5ba)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43970170191/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0nlgghspadxgwdv6i0sag5wcm9hxy15l-snappymail-3.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/80kcndpn9jgqd7sdhjwsapf9lmvalwkh-snappymail-3.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cgj04kqb0grw1h8h4rv2j2hd3cnhj08p-snappymail-3.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- snappymail

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- snappymail

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- snappymail
