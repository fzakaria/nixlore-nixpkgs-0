From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.pcsx-rearmed: 0-unstable-2026-09-05 -> 0-unstable-2026-10-02
Date: Thu, 22 Oct 2026 06:49:05 +0000
Message-ID: <569017.c6334631741@nixpkgs.nixlore.dev>
In-Reply-To: <569017@nixpkgs.nixlore.dev>
References: <569017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569017#issuecomment-6334631741
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569017`
Commit: [`a83468fd91079af9d77ffaee350c5dbcd30cce8d`](https://github.com/NixOS/nixpkgs/commit/a83468fd91079af9d77ffaee350c5dbcd30cce8d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a83468fd91079af9d77ffaee350c5dbcd30cce8d..pull/569017/head))
Merge: [`f84cde95ade14b2b2502c1fef03ce388da524f5d`](https://github.com/NixOS/nixpkgs/commit/f84cde95ade14b2b2502c1fef03ce388da524f5d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39628571489/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8mhdsmh77f8x2zxqfzwdfkmhbysxb39f-retroarch-with-cores-1.22.2 \
  /nix/store/0slj3g9mwylk6iba3g5h18kfk54a6anl-libretro-pcsx-rearmed-0-unstable-2026-10-02 \
  /nix/store/0m4dllj1y8m9lranyjik8plrqrnz3yji-retroarch-with-cores-1.22.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l7ky2ysil613nsdp6fgmldqfzxxs2088-retroarch-with-cores-1.22.2 \
  /nix/store/b477wx877q6x7s69l1gv9mzg86ac8i4v-libretro-pcsx-rearmed-0-unstable-2026-10-02 \
  /nix/store/bw2fb3k0znyg22mp8rxsrbh9dxj13bcp-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.pcsx-rearmed (libretro.pcsx_rearmed)
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.pcsx-rearmed (libretro.pcsx_rearmed)
- retroarch-full
- retroarch-free

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
