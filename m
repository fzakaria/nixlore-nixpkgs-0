From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galene: 1.0 -> 1.2.1
Date: Sun, 25 Oct 2026 03:51:34 +0000
Message-ID: <536386.c6393141283@nixpkgs.nixlore.dev>
In-Reply-To: <536386@nixpkgs.nixlore.dev>
References: <536386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536386#issuecomment-6393141283
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 536386`
Commit: [`c5117a2b1b0698396f2027b7312d6bf4dd34d4e7`](https://github.com/NixOS/nixpkgs/commit/c5117a2b1b0698396f2027b7312d6bf4dd34d4e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c5117a2b1b0698396f2027b7312d6bf4dd34d4e7..pull/536386/head))
Merge: [`8d44a54b99ece496dd210c25cf5c5a3b59fdaa64`](https://github.com/NixOS/nixpkgs/commit/8d44a54b99ece496dd210c25cf5c5a3b59fdaa64)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40159544286/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jcc35clb45mv208cjm71ia47ggwn9chb-galene-1.2.1-static \
  /nix/store/z2ypakvj0pfk0y1lw8qybikq3nxc49h0-galene-1.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v177pmifx8qsi222cfw1v7gdvhyxzlwb-galene-1.2.1-static \
  /nix/store/9bnb6xqisn6ybfslv9fahnp6rs5si7qm-galene-1.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- galene

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- galene
