From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: 2026.10.0 -> 2026.10.2
Date: Tue, 03 Nov 2026 06:52:18 +0000
Message-ID: <582100.c6597382581@nixpkgs.nixlore.dev>
In-Reply-To: <582100@nixpkgs.nixlore.dev>
References: <582100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582100#issuecomment-6597382581
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582100`
Commit: [`d469688455c95bd1cf473f1aac1fb2c34944ff4f`](https://github.com/NixOS/nixpkgs/commit/d469688455c95bd1cf473f1aac1fb2c34944ff4f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d469688455c95bd1cf473f1aac1fb2c34944ff4f..pull/582100/head))
Merge: [`ff694233531bae57c2a57bb0ad932d4af1fc9033`](https://github.com/NixOS/nixpkgs/commit/ff694233531bae57c2a57bb0ad932d4af1fc9033)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41590279414/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6aarraviqmyh8gfqspf4zzfkfy2az694-bitwarden-desktop-2026.10.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6hbpafkh4gy5fk8rnxs5g612n5k13fka-bitwarden-desktop-2026.10.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1xj9p57xhdpnvm8mwl8jf2h0gwvr8pkk-bitwarden-desktop-2026.10.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bitwarden-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bitwarden-desktop

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bitwarden-desktop
