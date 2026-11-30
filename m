From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerva: 1.84.6 -> 1.87.0
Date: Mon, 30 Nov 2026 23:30:20 +0000
Message-ID: <595682.c7295194434@nixpkgs.nixlore.dev>
In-Reply-To: <595682@nixpkgs.nixlore.dev>
References: <595682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595682#issuecomment-7295194434
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595682`
Commit: [`8eddbb87246321e70ea4ebbd842c86a08a219dcf`](https://github.com/NixOS/nixpkgs/commit/8eddbb87246321e70ea4ebbd842c86a08a219dcf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8eddbb87246321e70ea4ebbd842c86a08a219dcf..pull/595682/head))
Merge: [`47f02dfeed0f56f14e75c5c91c54a4ae05adc462`](https://github.com/NixOS/nixpkgs/commit/47f02dfeed0f56f14e75c5c91c54a4ae05adc462)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46499999776/attempts/3

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/296i69scfy2w89a2jha1x05i9nhgjrip-nerva-1.87.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l476c7z8alaxdn4fcwy1phmr0s5iy96r-nerva-1.87.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1jb1bsign4yz6hjf0g6b7h96i3m1arhp-nerva-1.87.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nerva

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nerva

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nerva
