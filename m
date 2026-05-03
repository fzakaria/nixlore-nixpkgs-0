From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coroot: 1.17.9 -> 1.19.7
Date: Sun, 03 May 2026 12:25:42 +0000
Message-ID: <516084.c4366163675@nixpkgs.nixlore.dev>
In-Reply-To: <516084@nixpkgs.nixlore.dev>
References: <516084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516084#issuecomment-4366163675
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516084`
Commit: [`bf083d3e2b99b78013aacbf79a19c719e6596f52`](https://github.com/NixOS/nixpkgs/commit/bf083d3e2b99b78013aacbf79a19c719e6596f52) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bf083d3e2b99b78013aacbf79a19c719e6596f52..pull/516084/head))
Merge: [`b972f3d024a735269dd1ece015dba76ea691456b`](https://github.com/NixOS/nixpkgs/commit/b972f3d024a735269dd1ece015dba76ea691456b)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25278447933

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516084-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/pw52jld9zadklcix0i9qnyfi8gphjwlh-coroot-1.19.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516084-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/qpkkwcda0cx8gb9h8i5lixlqpwgf4agy-coroot-1.19.7
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516084-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/58iz71al3s4imfi3s1m515a65zjpw3fx-coroot-1.19.7
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516084-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/glzf79y4h62hzjmq629shrz7im5ffpn7-coroot-1.19.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- coroot

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- coroot

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- coroot

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- coroot
