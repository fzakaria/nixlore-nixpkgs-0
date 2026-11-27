From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hayabusa-sec: 4.4.0 -> 4.5.0
Date: Fri, 27 Nov 2026 22:46:48 +0000
Message-ID: <594267.c7229611150@nixpkgs.nixlore.dev>
In-Reply-To: <594267@nixpkgs.nixlore.dev>
References: <594267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594267#issuecomment-7229611150
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594267`
Commit: [`afd49df3639a73063234e11d8a9b34ece9192ad8`](https://github.com/NixOS/nixpkgs/commit/afd49df3639a73063234e11d8a9b34ece9192ad8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/afd49df3639a73063234e11d8a9b34ece9192ad8..pull/594267/head))
Merge: [`663d5a113993bd0550b18caf7f4c83f48c9e0174`](https://github.com/NixOS/nixpkgs/commit/663d5a113993bd0550b18caf7f4c83f48c9e0174)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46077210237/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5cvgsld39l25x1pq368hn4ijzd6aq8zf-hayabusa-sec-4.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l5gm2qgdk316zxsailyky7bbwdl6avmb-hayabusa-sec-4.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bxw1ld5mdy5jqz73mxf4r7p0cq1cg3g5-hayabusa-sec-4.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hayabusa-sec

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hayabusa-sec

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hayabusa-sec
