From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] novelwriter: 26.1.2 -> 26.2.2
Date: Fri, 23 Oct 2026 01:10:27 +0000
Message-ID: <560811.c6354953048@nixpkgs.nixlore.dev>
In-Reply-To: <560811@nixpkgs.nixlore.dev>
References: <560811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560811#issuecomment-6354953048
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 560811`
Commit: [`f810d6242bcc5ac47621783c7c16563161637e7d`](https://github.com/NixOS/nixpkgs/commit/f810d6242bcc5ac47621783c7c16563161637e7d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f810d6242bcc5ac47621783c7c16563161637e7d..pull/560811/head))
Merge: [`a4a7e236e33543e63d0fd45ebe5195df5ce8d27d`](https://github.com/NixOS/nixpkgs/commit/a4a7e236e33543e63d0fd45ebe5195df5ce8d27d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39881704780/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yll9sd6l873w4ajsjy51zgyfjr1ryg3y-novelwriter-26.2.2-dist \
  /nix/store/vj8mph3xp4ryhaahjsy4p15iyifjzfa8-novelwriter-26.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zcz0hv0282sz7qklb5bd0y77srcz7a2p-novelwriter-26.2.2 \
  /nix/store/2gbffshzn6z2isdmsc92g748ng76abj9-novelwriter-26.2.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- novelwriter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- novelwriter

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
