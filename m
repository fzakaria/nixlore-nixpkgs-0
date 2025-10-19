From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 0.15.4 -> 0.15.8
Date: Sun, 19 Oct 2025 05:30:46 +0000
Message-ID: <453429.c3419230510@nixpkgs.nixlore.dev>
In-Reply-To: <453429@nixpkgs.nixlore.dev>
References: <453429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453429#issuecomment-3419230510
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453429`
Commit: [`7af066a57bf853e0c6013b371c9896dcac7b0397`](https://github.com/NixOS/nixpkgs/commit/7af066a57bf853e0c6013b371c9896dcac7b0397) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7af066a57bf853e0c6013b371c9896dcac7b0397..pull/453429/head))
Merge: [`a4b4b2038db979cf00545a53c704d755f6171574`](https://github.com/NixOS/nixpkgs/commit/a4b4b2038db979cf00545a53c704d755f6171574)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18625916589

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453429-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3d0zhrhhbjjghwlh8dg5c733gfrwnrvg-opencode-0.15.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453429-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/66aw2507q1wr9fg7lf6n8afkhlfydr7h-opencode-0.15.8
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453429-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bcck4hxk5dzkrmykvzvyq46sbdnsd3s3-opencode-0.15.8
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453429-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gxwv8knnn5ck0s06ak8hj9ns3hv7wiyw-opencode-0.15.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- opencode

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- opencode

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- opencode

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- opencode
