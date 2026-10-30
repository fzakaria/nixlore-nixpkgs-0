From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tk-safe: 26.2.6 -> 26.5.1
Date: Fri, 30 Oct 2026 11:39:17 +0000
Message-ID: <554639.c6521732227@nixpkgs.nixlore.dev>
In-Reply-To: <554639@nixpkgs.nixlore.dev>
References: <554639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554639#issuecomment-6521732227
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 554639`
Commit: [`b0c85b7abb7b08e6c4d5f04a34cca7572c242033`](https://github.com/NixOS/nixpkgs/commit/b0c85b7abb7b08e6c4d5f04a34cca7572c242033) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b0c85b7abb7b08e6c4d5f04a34cca7572c242033..pull/554639/head))
Merge: [`24da73a3b219a82699146de593561b750400dbcc`](https://github.com/NixOS/nixpkgs/commit/24da73a3b219a82699146de593561b750400dbcc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41049300304/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/69zvn4ynwbf7k6bmz1lz48xalv7d2z5b-tk-safe-26.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tk-safe

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
