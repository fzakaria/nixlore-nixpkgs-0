From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betteralign: 0.16.0 -> 0.16.1
Date: Sun, 22 Nov 2026 08:49:19 +0000
Message-ID: <591597.c7076757405@nixpkgs.nixlore.dev>
In-Reply-To: <591597@nixpkgs.nixlore.dev>
References: <591597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591597#issuecomment-7076757405
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591597`
Commit: [`0d4e09f0eca277196f1e30cf8c06692c4b206874`](https://github.com/NixOS/nixpkgs/commit/0d4e09f0eca277196f1e30cf8c06692c4b206874) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d4e09f0eca277196f1e30cf8c06692c4b206874..pull/591597/head))
Merge: [`0dbdd3b0b43a26b15f67b88a647d54327548d202`](https://github.com/NixOS/nixpkgs/commit/0dbdd3b0b43a26b15f67b88a647d54327548d202)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45002547574/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/slf2v9ddsy5l032z567si5il9sn78yk6-betteralign-0.16.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/klv5662src7bvz816wwygjcscb28q640-betteralign-0.16.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5swr32nvk5nsdl21j037b19ic9qmvz4c-betteralign-0.16.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- betteralign

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- betteralign

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- betteralign
