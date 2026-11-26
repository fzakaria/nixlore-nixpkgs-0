From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ketch: 0.21.0 -> 0.22.0
Date: Thu, 26 Nov 2026 02:02:11 +0000
Message-ID: <593174.c7180394514@nixpkgs.nixlore.dev>
In-Reply-To: <593174@nixpkgs.nixlore.dev>
References: <593174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593174#issuecomment-7180394514
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593174`
Commit: [`ba2021b6146291a17157c2fd6568a8b1a1a33f56`](https://github.com/NixOS/nixpkgs/commit/ba2021b6146291a17157c2fd6568a8b1a1a33f56) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba2021b6146291a17157c2fd6568a8b1a1a33f56..pull/593174/head))
Merge: [`cfcc63d9057b7741b7a350c25700a682c1188cae`](https://github.com/NixOS/nixpkgs/commit/cfcc63d9057b7741b7a350c25700a682c1188cae)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45739147547/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hznd94n7kkjlngxcav23icixdl405svp-ketch-0.21.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/323q37sy3ava4sg338y1zsra3jwpgamp-ketch-0.21.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ketch

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ketch

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ketch
