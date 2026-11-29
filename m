From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubelogin-oidc: 1.36.4 -> 1.36.5
Date: Sun, 29 Nov 2026 05:45:23 +0000
Message-ID: <594880.c7251440894@nixpkgs.nixlore.dev>
In-Reply-To: <594880@nixpkgs.nixlore.dev>
References: <594880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594880#issuecomment-7251440894
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594880`
Commit: [`6aeb11ec465e71fc4db36e3a49b0a5850973e776`](https://github.com/NixOS/nixpkgs/commit/6aeb11ec465e71fc4db36e3a49b0a5850973e776) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6aeb11ec465e71fc4db36e3a49b0a5850973e776..pull/594880/head))
Merge: [`f4da6f1cf65dca23dd832994619fd480e26f2737`](https://github.com/NixOS/nixpkgs/commit/f4da6f1cf65dca23dd832994619fd480e26f2737)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46229979984/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y3d502pwccadfjwfl4hpb4dkyy43s6k5-kubelogin-1.36.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/352y0pb1gi6i3nld32m875na8l9ylw3r-kubelogin-1.36.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubelogin-oidc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubelogin-oidc

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kubelogin-oidc
