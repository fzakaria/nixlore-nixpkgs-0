From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cordyceps: init at 0.8.0
Date: Thu, 02 Oct 2025 04:35:53 +0000
Message-ID: <447896.c3359022369@nixpkgs.nixlore.dev>
In-Reply-To: <447896@nixpkgs.nixlore.dev>
References: <447896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447896#issuecomment-3359022369
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 447896`
Commit: [`102c04b578b69f421e01e18261ed00556df88edf`](https://github.com/NixOS/nixpkgs/commit/102c04b578b69f421e01e18261ed00556df88edf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/102c04b578b69f421e01e18261ed00556df88edf..pull/447896/head))
Merge: [`473a469565c89780d2d3d84334c984cc226418d5`](https://github.com/NixOS/nixpkgs/commit/473a469565c89780d2d3d84334c984cc226418d5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18183229491

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-447896-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4pbsnmfpdvp3r0qwzx68qy84ci7i0my0-cordyceps-0.8.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-447896-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4br9bifscfmp5pbqj5s1l9zry0mp8hqk-cordyceps-0.8.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-447896-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ppcw1mfqhl71lr0fw3angz4f0hm8yd6i-cordyceps-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-447896-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m46w47rwgr7kdh88aidz9arvq1p73z0b-cordyceps-0.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cordyceps

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cordyceps

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cordyceps

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cordyceps
