From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seqhasher: init at 1.2.0
Date: Mon, 08 Jun 2026 15:16:28 +0000
Message-ID: <529114.c4650461704@nixpkgs.nixlore.dev>
In-Reply-To: <529114@nixpkgs.nixlore.dev>
References: <529114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529114#issuecomment-4650461704
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529114`
Commit: [`f9f8b12f9170c5d7a81935c0b94111f2e3166446`](https://github.com/NixOS/nixpkgs/commit/f9f8b12f9170c5d7a81935c0b94111f2e3166446) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f9f8b12f9170c5d7a81935c0b94111f2e3166446..pull/529114/head))
Merge: [`493aa592eb0026d00927d36a68b657d4b2a3516d`](https://github.com/NixOS/nixpkgs/commit/493aa592eb0026d00927d36a68b657d4b2a3516d)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/27147232392

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529114-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/9mpcgjnccdjrsv4rm0fmfgrhg8hrmpqh-seqhasher-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529114-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/xryajqds5mqyp8xjn9q17av96gqdq7i9-seqhasher-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529114-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/h9sadp4zcn0icwnmpwv3bbnjz7dyyzn0-seqhasher-1.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- seqhasher

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- seqhasher

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- seqhasher
