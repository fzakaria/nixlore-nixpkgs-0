From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icingaweb2: 2.12.6 -> 2.14.1
Date: Wed, 11 Nov 2026 13:26:50 +0000
Message-ID: <585388.c6797075297@nixpkgs.nixlore.dev>
In-Reply-To: <585388@nixpkgs.nixlore.dev>
References: <585388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585388#issuecomment-6797075297
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585388`
Commit: [`7013de71398c1328baaf781108bd21ac61eda707`](https://github.com/NixOS/nixpkgs/commit/7013de71398c1328baaf781108bd21ac61eda707) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7013de71398c1328baaf781108bd21ac61eda707..pull/585388/head))
Merge: [`739faf42374b5176cd697eb4570c3aaaa4dfe9fc`](https://github.com/NixOS/nixpkgs/commit/739faf42374b5176cd697eb4570c3aaaa4dfe9fc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43028415083/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1kb99da8n8gcyd0gj8yxfyqnmc58n9g4-icingaweb2-2.14.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wab0hwwa9maqkx27hjmr3sh15sbxrlkz-icingaweb2-2.14.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ya38win81d7m8h5vn6d8xi83rgji4zk9-icingaweb2-2.14.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- icingaweb2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- icingaweb2

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- icingaweb2
