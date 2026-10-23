From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scite: 5.6.5 -> 5.7.0
Date: Fri, 23 Oct 2026 07:32:06 +0000
Message-ID: <555281.c6359873770@nixpkgs.nixlore.dev>
In-Reply-To: <555281@nixpkgs.nixlore.dev>
References: <555281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555281#issuecomment-6359873770
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 555281`
Commit: [`bd7538f98c73901537bd370396e0635c1d453723`](https://github.com/NixOS/nixpkgs/commit/bd7538f98c73901537bd370396e0635c1d453723) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bd7538f98c73901537bd370396e0635c1d453723..pull/555281/head))
Merge: [`0a949d9bb475d78aaaae51c3523dea634f6eea21`](https://github.com/NixOS/nixpkgs/commit/0a949d9bb475d78aaaae51c3523dea634f6eea21)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39917665882/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/svz63s5mk818jfww3b2sb0xbxhll82za-scite-5.6.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ag8vxvl4bbxq5j59zs617l04g8nva0bm-scite-5.6.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- scite

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- scite

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
