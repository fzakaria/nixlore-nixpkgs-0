From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedoom: init at 0.13.0
Date: Fri, 27 Feb 2026 06:49:55 +0000
Message-ID: <494611.c3971150334@nixpkgs.nixlore.dev>
In-Reply-To: <494611@nixpkgs.nixlore.dev>
References: <494611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494611#issuecomment-3971150334
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494611`
Commit: [`5018aa69ab216150c7a839a4e6cd2f5087c1b0fa`](https://github.com/NixOS/nixpkgs/commit/5018aa69ab216150c7a839a4e6cd2f5087c1b0fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5018aa69ab216150c7a839a4e6cd2f5087c1b0fa..pull/494611/head))
Merge: [`34979ae78427bffff7dee4af424814192113e24d`](https://github.com/NixOS/nixpkgs/commit/34979ae78427bffff7dee4af424814192113e24d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/22475844605

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-494611-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l2w0nzrgkf5zzqh4xvx6fjwsdb3nw2qj-freedoom-0.13.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-494611-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p5dkbms6f97l9adf2q8cdr58v3lldyfc-freedoom-0.13.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-494611-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ljdpa9iq902c2fhz2kj7mail32wij94a-freedoom-0.13.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-494611-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2nijxva205ryh6sy56zpwbgizxi997g5-freedoom-0.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- freedoom

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- freedoom

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- freedoom

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- freedoom
