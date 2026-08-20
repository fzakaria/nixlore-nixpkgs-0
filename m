From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lark-cli: 1.0.58 -> 1.0.88, build API registry from the official release binary
Date: Thu, 20 Aug 2026 07:19:25 +0000
Message-ID: <554000.c5352699373@nixpkgs.nixlore.dev>
In-Reply-To: <554000@nixpkgs.nixlore.dev>
References: <554000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554000#issuecomment-5352699373
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 554000`
Commit: [`0079a49e41b66e7313d9d4885e49e2a8a724211b`](https://github.com/NixOS/nixpkgs/commit/0079a49e41b66e7313d9d4885e49e2a8a724211b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0079a49e41b66e7313d9d4885e49e2a8a724211b..pull/554000/head))
Merge: [`e4a753b1d00e7b15abb337e8276ee6a98fdeffe5`](https://github.com/NixOS/nixpkgs/commit/e4a753b1d00e7b15abb337e8276ee6a98fdeffe5)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/32343048354/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/jq4y03d078b6knc8bhnp4pm8symlhrs7-lark-cli-1.0.88
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/0d9hqkbiw65fhr3irg17cy7z8qp54vrq-lark-cli-1.0.88
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/k1yvxidbk1r9ncnns5vam8q69875g4g2-lark-cli-1.0.88
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lark-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lark-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- lark-cli
