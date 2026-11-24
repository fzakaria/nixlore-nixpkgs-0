From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.fceumm: 0-unstable-2026-11-02 -> 0-unstable-2026-11-22
Date: Tue, 24 Nov 2026 05:12:07 +0000
Message-ID: <592255.c7122720465@nixpkgs.nixlore.dev>
In-Reply-To: <592255@nixpkgs.nixlore.dev>
References: <592255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592255#issuecomment-7122720465
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592255`
Commit: [`e83130e873ec0c8965b3ed3f7c9fdbe4d00348a0`](https://github.com/NixOS/nixpkgs/commit/e83130e873ec0c8965b3ed3f7c9fdbe4d00348a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e83130e873ec0c8965b3ed3f7c9fdbe4d00348a0..pull/592255/head))
Merge: [`05e878acfdba7c4919de7525cab52485f8abdf38`](https://github.com/NixOS/nixpkgs/commit/05e878acfdba7c4919de7525cab52485f8abdf38)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45326691391/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qdhaph7ba2j9613z6ffghqhwixrkh8fc-retroarch-with-cores-1.22.2 \
  /nix/store/3xyhyif205lgrfm9q6hwpnx93nrrbz9m-libretro-fceumm-0-unstable-2026-11-22 \
  /nix/store/vgp07735mjrxdjyvbdbvhrrjc8ybjsan-retroarch-with-cores-1.22.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/arpn275jkvyp0w0v31j6czmslkg5wp7y-libretro-fceumm-0-unstable-2026-11-22 \
  /nix/store/7ijabdyb8kl36a6afbn7qmjs0i4gasa1-retroarch-with-cores-1.22.2 \
  /nix/store/cb4vdwg4a6rc5wjdg9hi05r5by7j3bfp-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.fceumm
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.fceumm
- retroarch-free
- retroarch-full
