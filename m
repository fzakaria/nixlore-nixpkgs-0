From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 5.2.2 -> 5.2.3
Date: Tue, 03 Nov 2026 14:23:20 +0000
Message-ID: <581066.c6606317127@nixpkgs.nixlore.dev>
In-Reply-To: <581066@nixpkgs.nixlore.dev>
References: <581066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581066#issuecomment-6606317127
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581066`
Commit: [`c67bd67218d8a4c7eba8b8ba796bd82b64afc885`](https://github.com/NixOS/nixpkgs/commit/c67bd67218d8a4c7eba8b8ba796bd82b64afc885) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c67bd67218d8a4c7eba8b8ba796bd82b64afc885..pull/581066/head))
Merge: [`4f434bdfacda817cd650f5a3eed8ae1db9287a08`](https://github.com/NixOS/nixpkgs/commit/4f434bdfacda817cd650f5a3eed8ae1db9287a08)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41624603132/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9wg2rcwm24aq9b3xh9w9fmfdrzfycv86-blender-5.2.3 \
  /nix/store/16mw4yi13ivix81fvzk158bnzn94rr8m-blendfarm-1.1.6 \
  /nix/store/2194yw0msx3x28y5j01hplyll55aj73m-blender-5.2.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hf00k2mdwrh958js6fgy5b30za5vghy2-blendfarm-1.1.6 \
  /nix/store/qk4fn48m9clvk3l57la3wf7gkxxl47lr-blender-5.2.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2rqcqsp3ww61r0qw46izbppssz3bnqxg-blender-5.2.3
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- blender
- blendfarm
- blender-oneapi

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- blender
- blendfarm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- blender
