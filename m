From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea-actions-runner: 6.0.0 -> 6.2.0
Date: Thu, 26 Nov 2026 01:44:33 +0000
Message-ID: <593271.c7180078553@nixpkgs.nixlore.dev>
In-Reply-To: <593271@nixpkgs.nixlore.dev>
References: <593271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593271#issuecomment-7180078553
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593271`
Commit: [`9ef85b1791c5e282bb9d6aeacc18262105c67da2`](https://github.com/NixOS/nixpkgs/commit/9ef85b1791c5e282bb9d6aeacc18262105c67da2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ef85b1791c5e282bb9d6aeacc18262105c67da2..pull/593271/head))
Merge: [`08f0f33251652508b3c9c8646663aedd9df9264e`](https://github.com/NixOS/nixpkgs/commit/08f0f33251652508b3c9c8646663aedd9df9264e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45737033149/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g0073cc2a0l8i59nj5ly1gaqcyk00jc8-gitea-actions-runner-6.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y01fq7fnq6slnfc8zf8zr2n31prlpwr2-gitea-actions-runner-6.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8l073h000xkjiq8q6f54vx3v4wy1nghn-gitea-actions-runner-6.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitea-actions-runner

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitea-actions-runner

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitea-actions-runner
