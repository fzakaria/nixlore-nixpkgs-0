From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpd: 2.3.10 -> 2.3.11
Date: Fri, 23 Oct 2026 12:22:17 +0000
Message-ID: <551879.c6364763054@nixpkgs.nixlore.dev>
In-Reply-To: <551879@nixpkgs.nixlore.dev>
References: <551879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551879#issuecomment-6364763054
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 551879`
Commit: [`b55abf1ad95a9d20f67b467a50978e241800907f`](https://github.com/NixOS/nixpkgs/commit/b55abf1ad95a9d20f67b467a50978e241800907f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b55abf1ad95a9d20f67b467a50978e241800907f..pull/551879/head))
Merge: [`b8007882415c31ba4e1ab4ec590ea7614ccfd5bb`](https://github.com/NixOS/nixpkgs/commit/b8007882415c31ba4e1ab4ec590ea7614ccfd5bb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39951949468/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/alpaij97fkaz0021a8xkb8b6jpm84gh2-miniupnpd-2.3.11 \
  /nix/store/46d4jzcmk7c5bgs6ca4snji8afhfy1q6-miniupnpd-2.3.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6yls955qm4sj62nbgsn1sw4g9sljql8v-miniupnpd-2.3.11 \
  /nix/store/jzbdax9ssz5ralhxv90fzrmzyy42lg0g-miniupnpd-2.3.11
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- miniupnpd-nftables
- miniupnpd

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- miniupnpd-nftables
- miniupnpd

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
