From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 0.15.2 -> 0.15.4
Date: Thu, 16 Oct 2025 16:27:28 +0000
Message-ID: <452506.c3411690446@nixpkgs.nixlore.dev>
In-Reply-To: <452506@nixpkgs.nixlore.dev>
References: <452506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452506#issuecomment-3411690446
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452506`
Commit: [`39d1bc6b4fec1a96303c896bef7cb0c2e1ddfe17`](https://github.com/NixOS/nixpkgs/commit/39d1bc6b4fec1a96303c896bef7cb0c2e1ddfe17) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/39d1bc6b4fec1a96303c896bef7cb0c2e1ddfe17..pull/452506/head))
Merge: [`d5a9a095db1728d956f5b293f720e2eac7e973a1`](https://github.com/NixOS/nixpkgs/commit/d5a9a095db1728d956f5b293f720e2eac7e973a1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18567688726

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452506-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/170z72bpwmz9kask54xnpnk1fmh0z6is-opencode-0.15.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452506-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fs6nbd8nx4bd6nlsp6lflk60zqcl29xl-opencode-0.15.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-452506-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q80d4j829b7d3rgvxnk9rwdws9g1bsd4-opencode-0.15.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-452506-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kvrcdhx623ys2y00grn9nippzgw3qng9-opencode-0.15.4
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
