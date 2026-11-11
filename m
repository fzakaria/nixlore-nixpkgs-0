From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rutorrent: 5.3.19 -> 5.3.22
Date: Wed, 11 Nov 2026 12:00:45 +0000
Message-ID: <586091.c6795230967@nixpkgs.nixlore.dev>
In-Reply-To: <586091@nixpkgs.nixlore.dev>
References: <586091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586091#issuecomment-6795230967
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586091`
Commit: [`cbc2e55c5446021d86dc5860c536178a94852900`](https://github.com/NixOS/nixpkgs/commit/cbc2e55c5446021d86dc5860c536178a94852900) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cbc2e55c5446021d86dc5860c536178a94852900..pull/586091/head))
Merge: [`9e69afb6984026aa79f689f5708616ab667d86a8`](https://github.com/NixOS/nixpkgs/commit/9e69afb6984026aa79f689f5708616ab667d86a8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43016010731/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hf2fvhlrsg6apda223bxadh4929mc2pr-rutorrent-5.3.22
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c8hzhawgj6b5frds4229ra2k0ihpx5q6-rutorrent-5.3.22
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3ym719x6rjlc0rw4d1n4il120s77wc53-rutorrent-5.3.22
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rutorrent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rutorrent

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rutorrent
