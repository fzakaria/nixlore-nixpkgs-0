From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: 2.338.0 -> 2.338.2
Date: Tue, 03 Nov 2026 11:39:02 +0000
Message-ID: <580921.c6602817358@nixpkgs.nixlore.dev>
In-Reply-To: <580921@nixpkgs.nixlore.dev>
References: <580921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580921#issuecomment-6602817358
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580921`
Commit: [`dde5f4fba691938f039c5c64e0499d3bd7f389cf`](https://github.com/NixOS/nixpkgs/commit/dde5f4fba691938f039c5c64e0499d3bd7f389cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dde5f4fba691938f039c5c64e0499d3bd7f389cf..pull/580921/head))
Merge: [`d4e28ebfb8f46456d566353061488cbcd213b584`](https://github.com/NixOS/nixpkgs/commit/d4e28ebfb8f46456d566353061488cbcd213b584)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41627921695/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6ir1x295ddfis0g51dn6gdv1zagfkbzk-github-runner-2.338.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wi4ln758vib5b6pyrqs04yhg75x4b7yk-github-runner-2.338.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- github-runner

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- github-runner

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- github-runner
