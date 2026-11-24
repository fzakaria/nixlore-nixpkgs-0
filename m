From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkmate: 1.5.3 -> 1.7.0
Date: Tue, 24 Nov 2026 04:32:44 +0000
Message-ID: <592377.c7122116837@nixpkgs.nixlore.dev>
In-Reply-To: <592377@nixpkgs.nixlore.dev>
References: <592377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592377#issuecomment-7122116837
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592377`
Commit: [`b65e53e9d56586b32eea360542ab2187d84988ca`](https://github.com/NixOS/nixpkgs/commit/b65e53e9d56586b32eea360542ab2187d84988ca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b65e53e9d56586b32eea360542ab2187d84988ca..pull/592377/head))
Merge: [`a87fa1abeed93839a0f0b7d4108f5cb72cf900fe`](https://github.com/NixOS/nixpkgs/commit/a87fa1abeed93839a0f0b7d4108f5cb72cf900fe)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45325705536/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p6cwgy88633f9xf4mp5wibiz7v1vyd1n-checkmate-1.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zkrd3p6ymxihs459vgczaf586bzcv24i-checkmate-1.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n60dgw904pzp3i7wmy8vndg23dkq4wmi-checkmate-1.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- checkmate

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- checkmate

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- checkmate
