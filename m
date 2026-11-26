From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar-scanner-cli-minimal: 8.4.0.16527 -> 8.5.0.16571
Date: Thu, 26 Nov 2026 04:16:27 +0000
Message-ID: <592788.c7182450060@nixpkgs.nixlore.dev>
In-Reply-To: <592788@nixpkgs.nixlore.dev>
References: <592788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592788#issuecomment-7182450060
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592788`
Commit: [`cd17a8cb545329f1753aeef979e34218b3df1aeb`](https://github.com/NixOS/nixpkgs/commit/cd17a8cb545329f1753aeef979e34218b3df1aeb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cd17a8cb545329f1753aeef979e34218b3df1aeb..pull/592788/head))
Merge: [`64600d1e556985897397011bf9266b1f9d298861`](https://github.com/NixOS/nixpkgs/commit/64600d1e556985897397011bf9266b1f9d298861)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45752670325/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/037hfzrsmllwv9ydnakvh9ayw3gl9gv2-sonar-scanner-cli-8.5.0.16571 \
  /nix/store/ii6rwir9r4cr8iz5lqznvvk93f0ckwhs-sonar-scanner-cli-8.5.0.16571
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/539lvp3yy5grpgwxza02y23dyw6m17i9-sonar-scanner-cli-8.5.0.16571 \
  /nix/store/0nj1fw4dimlsc7ay1ll20zaxlxc299pn-sonar-scanner-cli-8.5.0.16571
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6s9iam42qhn60hlpmd36rl7qqg5nm1bk-sonar-scanner-cli-8.5.0.16571 \
  /nix/store/gfn5zwllp27m2m32dq36rkh11pywjl0g-sonar-scanner-cli-8.5.0.16571
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- sonar-scanner-cli
- sonar-scanner-cli-minimal

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- sonar-scanner-cli-minimal
- sonar-scanner-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- sonar-scanner-cli
- sonar-scanner-cli-minimal
