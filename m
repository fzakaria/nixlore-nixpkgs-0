From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ord: 0.27.1 -> 0.29.0
Date: Fri, 07 Aug 2026 15:00:55 +0000
Message-ID: <550185.c5218652704@nixpkgs.nixlore.dev>
In-Reply-To: <550185@nixpkgs.nixlore.dev>
References: <550185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550185#issuecomment-5218652704
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550185`
Commit: [`f2a80704b36b48571dc2e991cab1abadd5d4f70e`](https://github.com/NixOS/nixpkgs/commit/f2a80704b36b48571dc2e991cab1abadd5d4f70e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f2a80704b36b48571dc2e991cab1abadd5d4f70e..pull/550185/head))
Merge: [`9dae91de1a46fcf0aac0db66f00fafa236370392`](https://github.com/NixOS/nixpkgs/commit/9dae91de1a46fcf0aac0db66f00fafa236370392)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31189008311/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/13k7wma9n5bhrp9kr022xhzi9xdvadfz-ord-0.29.0 \
  /nix/store/cv2pmya9gx0dscf1vlc6lp08r4h7h2yp-config-nix-unit
```
---
### `aarch64-darwin` (sandbox = false)
:white_check_mark: 2 packages built:

- ord
- tests.config-nix-unit
