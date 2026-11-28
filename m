From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: 7.10.7 -> 8.0.2
Date: Sat, 28 Nov 2026 12:18:34 +0000
Message-ID: <594539.c7239137320@nixpkgs.nixlore.dev>
In-Reply-To: <594539@nixpkgs.nixlore.dev>
References: <594539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594539#issuecomment-7239137320
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594539`
Commit: [`0dad6e6ed28615c5652e7db3309978c9ec0ec1ed`](https://github.com/NixOS/nixpkgs/commit/0dad6e6ed28615c5652e7db3309978c9ec0ec1ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0dad6e6ed28615c5652e7db3309978c9ec0ec1ed..pull/594539/head))
Merge: [`4fffa2a215c4c669393adbcbd7b3b068bf03f1f4`](https://github.com/NixOS/nixpkgs/commit/4fffa2a215c4c669393adbcbd7b3b068bf03f1f4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46143366921/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1j169pzqq6xq4xfk524zd9cngdj51z9c-libpqxx-8.0.2-doc \
  /nix/store/g4qfccxi744cbi70qpq75gwfziis4fr9-libpqxx-8.0.2 \
  /nix/store/z57api4i04mn5wk305cz5wbwlclncfgf-libpqxx-8.0.2-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9h4pkp77w1gnacr2mby587ad6zlp78sv-libpqxx-8.0.2-dev \
  /nix/store/1lvli087h8jar6iiarhv7l061naii2x3-libpqxx-8.0.2 \
  /nix/store/98whxg9sg1pnq28ix37jk786ihbf3wv9-libpqxx-8.0.2-doc
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/80i3k9sg9d4aa05vp39l247ila7wsvc8-libpqxx-8.0.2 \
  /nix/store/v3mdldi6cdd6rrsfmrvyz5y6m5v94g2c-libpqxx-8.0.2-doc \
  /nix/store/hp70z1ihblp7airpyna09xrw0lknkxyf-libpqxx-8.0.2-dev
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- libpqxx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- libpqxx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- libpqxx
