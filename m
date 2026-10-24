From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clink: 2024.12.07-unstable-2026-09-11 -> 2024.12.07-unstable-2026-10-18
Date: Sat, 24 Oct 2026 22:38:04 +0000
Message-ID: <578309.c6390421286@nixpkgs.nixlore.dev>
In-Reply-To: <578309@nixpkgs.nixlore.dev>
References: <578309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578309#issuecomment-6390421286
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578309`
Commit: [`48da605cc16d01226c6529147df55d22c1e7abff`](https://github.com/NixOS/nixpkgs/commit/48da605cc16d01226c6529147df55d22c1e7abff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/48da605cc16d01226c6529147df55d22c1e7abff..pull/578309/head))
Merge: [`6d242ccbc2249b93ea627e4f6cb5d4b1819bc2f8`](https://github.com/NixOS/nixpkgs/commit/6d242ccbc2249b93ea627e4f6cb5d4b1819bc2f8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40138272811/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y4qgqd8r2zjqvjd5ir08hlka6qxb5kyi-clink-2024.12.07-unstable-2026-10-18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m39q35r9gmjywdd98azxk7r17kba3b9d-clink-2024.12.07-unstable-2026-10-18
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bzzrhw4lqmdayh6npfydl4c5kb926vwz-clink-2024.12.07-unstable-2026-10-18
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clink

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clink

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- clink
