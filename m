From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solo5: 0.10.1 -> 0.13.1
Date: Sun, 25 Oct 2026 04:57:54 +0000
Message-ID: <528947.c6393672055@nixpkgs.nixlore.dev>
In-Reply-To: <528947@nixpkgs.nixlore.dev>
References: <528947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528947#issuecomment-6393672055
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 528947`
Commit: [`672688d64be774c373d6c305d41dbfff25db7586`](https://github.com/NixOS/nixpkgs/commit/672688d64be774c373d6c305d41dbfff25db7586) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/672688d64be774c373d6c305d41dbfff25db7586..pull/528947/head))
Merge: [`61ab8b3ad340b83069a9987191f0bfbe60194eee`](https://github.com/NixOS/nixpkgs/commit/61ab8b3ad340b83069a9987191f0bfbe60194eee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40163487916/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/41xb2lsbsralbl4cqkkvqrghza79y3zw-solo5-0.13.0 \
  /nix/store/x68ybya8wg9k7lsdmfk5sclfrpz822kc-solo5-0.13.0-debug \
  /nix/store/mf42frsvz9c8cz08fnr2g9rzdgzsrjlq-ocaml-solo5-1.3.4
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- solo5
- ocamlPackages.ocaml-solo5 (ocamlPackages_latest.ocaml-solo5)

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
