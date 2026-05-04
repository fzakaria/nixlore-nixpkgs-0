From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cli53: 0.8.22 -> 0.9.0
Date: Mon, 04 May 2026 11:49:37 +0000
Message-ID: <516473.c4370776187@nixpkgs.nixlore.dev>
In-Reply-To: <516473@nixpkgs.nixlore.dev>
References: <516473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516473#issuecomment-4370776187
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516473`
Commit: [`c28707dd5b6c57b54317028f7adb98c870a915f3`](https://github.com/NixOS/nixpkgs/commit/c28707dd5b6c57b54317028f7adb98c870a915f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c28707dd5b6c57b54317028f7adb98c870a915f3..pull/516473/head))
Merge: [`836450e685b2c8aed19688def36fc84a4f61f80b`](https://github.com/NixOS/nixpkgs/commit/836450e685b2c8aed19688def36fc84a4f61f80b)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25316700338

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516473-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/qb7b9cqawi9x2871g4rd0m679z3rhpgf-cli53-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516473-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/090d4irajshr36qg55dqi6vgnl58a7y1-cli53-0.9.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516473-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/j9izgvzgcqfazgyyb3w691wrzwjzpl06-cli53-0.9.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516473-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/sldz1r76dr438qa7vg98p94rghvj6z1g-cli53-0.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cli53

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cli53

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cli53

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cli53
