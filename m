From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usb-modeswitch: fix systemd service
Date: Sun, 18 Jan 2026 00:11:40 +0000
Message-ID: <481179.c3764512359@nixpkgs.nixlore.dev>
In-Reply-To: <481179@nixpkgs.nixlore.dev>
References: <481179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481179#issuecomment-3764512359
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481179`
Commit: [`e5dd8d7ee483824bcbaee5f9b3f3ee24c2a5519f`](https://github.com/NixOS/nixpkgs/commit/e5dd8d7ee483824bcbaee5f9b3f3ee24c2a5519f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e5dd8d7ee483824bcbaee5f9b3f3ee24c2a5519f..pull/481179/head))
Merge: [`9004eb0520885c4df113dc5474ec0d1bf5e5ca53`](https://github.com/NixOS/nixpkgs/commit/9004eb0520885c4df113dc5474ec0d1bf5e5ca53)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/21102829381

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481179-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yc4qg45gbxay7lkak0g863wds5q75dxq-usb-modeswitch-data-20251207 \
  /nix/store/pcnn4niw105s20p90jpibkgp09wa9ni9-usb-modeswitch-2.6.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481179-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kzxfyfmk3wvi9n0z5jgx7i7rg9nks7fw-usb-modeswitch-2.6.2 \
  /nix/store/akrbq3njq4f0njwbpi5a2x9sf0fbcq09-usb-modeswitch-data-20251207
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- usb-modeswitch
- usb-modeswitch-data

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- usb-modeswitch
- usb-modeswitch-data

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
