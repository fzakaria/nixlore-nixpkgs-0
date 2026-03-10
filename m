From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qman: init at 1.5.1
Date: Tue, 10 Mar 2026 21:28:11 +0000
Message-ID: <434438.c4034588308@nixpkgs.nixlore.dev>
In-Reply-To: <434438@nixpkgs.nixlore.dev>
References: <434438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434438#issuecomment-4034588308
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434438`
Commit: [`57ff75382665ef4dbf5f580e6c519ffdd7617145`](https://github.com/NixOS/nixpkgs/commit/57ff75382665ef4dbf5f580e6c519ffdd7617145) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57ff75382665ef4dbf5f580e6c519ffdd7617145..pull/434438/head))
Merge: [`f003c6a86b0a8cbee6c664fe686b7fb1f26ba600`](https://github.com/NixOS/nixpkgs/commit/f003c6a86b0a8cbee6c664fe686b7fb1f26ba600)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/22924867279

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434438-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/higickkqy6m3ivwm9dgkg1a0b9q6g0sd-qman-1.5.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434438-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0zp4r69myvx6my58m5igdk9r0j2g08fp-qman-1.5.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434438-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vripi293i6qcb90h81i72pmng81b81qn-qman-1.5.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434438-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x94qsyn88cygaszxpqj682jjqaj562kd-qman-1.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- qman

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- qman

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- qman

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- qman
