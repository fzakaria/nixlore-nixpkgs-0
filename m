From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ixwebsocket: 12.1.0 -> 13.0.0
Date: Mon, 30 Nov 2026 05:39:13 +0000
Message-ID: <595311.c7269873339@nixpkgs.nixlore.dev>
In-Reply-To: <595311@nixpkgs.nixlore.dev>
References: <595311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595311#issuecomment-7269873339
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595311`
Commit: [`caae970a26b2b02b0eac70a1e6a93e625cb3c148`](https://github.com/NixOS/nixpkgs/commit/caae970a26b2b02b0eac70a1e6a93e625cb3c148) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/caae970a26b2b02b0eac70a1e6a93e625cb3c148..pull/595311/head))
Merge: [`19f67728b03e45b26b8b108e1b8a382e9db2539e`](https://github.com/NixOS/nixpkgs/commit/19f67728b03e45b26b8b108e1b8a382e9db2539e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46357997869/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jkfqk931ixq192l3px4d0g90chlc6sdq-apcpp-0-unstable-2026-08-25 \
  /nix/store/p8kfbb8ygyni6q50kkn1z8c3zgyf64fb-ixwebsocket-13.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1fmblday4y0cmndj6xi3rjh70lgbw1z7-apcpp-0-unstable-2026-08-25 \
  /nix/store/3x37g79yz38nh6kjkanrr4dlkmngja33-ixwebsocket-13.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7zddgpdfsxsp3901x4qsajg0rl9wf8dh-apcpp-0-unstable-2026-08-25 \
  /nix/store/zlfm2nzvd1j5gl8n7l6s6z5clv8d2h8n-ixwebsocket-13.0.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- sm64ap

  :white_check_mark: 2 packages built:

- ixwebsocket
- apcpp

---
### `aarch64-linux`

  :x: 1 package failed to build:

- sm64ap

  :white_check_mark: 2 packages built:

- ixwebsocket
- apcpp

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- sm64ap

  :white_check_mark: 2 packages built:

- apcpp
- ixwebsocket
