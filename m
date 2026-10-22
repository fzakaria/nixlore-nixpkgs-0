From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yffi: 0.27.4 -> 0.28.2
Date: Thu, 22 Oct 2026 15:28:50 +0000
Message-ID: <564156.c6344556715@nixpkgs.nixlore.dev>
In-Reply-To: <564156@nixpkgs.nixlore.dev>
References: <564156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564156#issuecomment-6344556715
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 564156`
Commit: [`e78c211a176a2f99796d7a9378477422e49bcf63`](https://github.com/NixOS/nixpkgs/commit/e78c211a176a2f99796d7a9378477422e49bcf63) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e78c211a176a2f99796d7a9378477422e49bcf63..pull/564156/head))
Merge: [`a4df1aa475d11df9fab17d3218e8071f7d860362`](https://github.com/NixOS/nixpkgs/commit/a4df1aa475d11df9fab17d3218e8071f7d860362)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39803714097/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qk5nxd0swyc30mcizgfv5n5klva11sw9-yffi-0.28.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/89s4n04z1jv3dk7jamy5w18lq9qngs8g-yffi-0.28.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yffi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yffi

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
