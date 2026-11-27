From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torrserver: 150 -> 152
Date: Fri, 27 Nov 2026 23:15:31 +0000
Message-ID: <594087.c7229999196@nixpkgs.nixlore.dev>
In-Reply-To: <594087@nixpkgs.nixlore.dev>
References: <594087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594087#issuecomment-7229999196
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594087`
Commit: [`d435c348ee1bdcb98309d07c5d1c789deb64efd6`](https://github.com/NixOS/nixpkgs/commit/d435c348ee1bdcb98309d07c5d1c789deb64efd6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d435c348ee1bdcb98309d07c5d1c789deb64efd6..pull/594087/head))
Merge: [`ba559b9e2e8c7bf223372094abc8c51d729a3359`](https://github.com/NixOS/nixpkgs/commit/ba559b9e2e8c7bf223372094abc8c51d729a3359)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46079950058/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9sb17hr73yxd53hqlfqwvsi2f5z8akjq-torrserver-152
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ymlpqc9mc9zr2xfcp94mka33cjirns97-torrserver-152
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vr2s69bw9lg3j4wrz99wl5b8cyh7dalr-torrserver-152
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- torrserver

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- torrserver

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- torrserver
