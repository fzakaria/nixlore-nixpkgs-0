From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jwt_tool: init at 2.3.0
Date: Tue, 24 Mar 2026 22:34:59 +0000
Message-ID: <502043.c4121853573@nixpkgs.nixlore.dev>
In-Reply-To: <502043@nixpkgs.nixlore.dev>
References: <502043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502043#issuecomment-4121853573
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502043`
Commit: [`ba2820bbf003c741250bd1a15bce6ea31ec187c3`](https://github.com/NixOS/nixpkgs/commit/ba2820bbf003c741250bd1a15bce6ea31ec187c3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba2820bbf003c741250bd1a15bce6ea31ec187c3..pull/502043/head))
Merge: [`5264fdbd22556f81549b51a07a69e519a4eb8af1`](https://github.com/NixOS/nixpkgs/commit/5264fdbd22556f81549b51a07a69e519a4eb8af1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23515345835

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502043-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8xa7abqrvvsj4v70v2hykvdp86m1jkfh-jwt_tool-2.3.0 \
  /nix/store/72hkibc8hz44knfbdib9m4mbm7dmsnx4-python3.13-cprint-1.2.2 \
  /nix/store/s3v130h0v0lpi1j4a5vmkm7b7f7k5phq-python3.13-cprint-1.2.2-dist \
  /nix/store/4ydgbn5fa7m0lwv1y19vjgql9y0zdv1z-python3.14-cprint-1.2.2 \
  /nix/store/nhpqvwaq4ikk8gyaar4j5vsilrcd92b0-python3.14-cprint-1.2.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502043-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r4yaarz7jd1qkah3qrby7l89d48xzg96-jwt_tool-2.3.0 \
  /nix/store/j0zr16habwvgizqps8wypxdnmajliiq5-python3.13-cprint-1.2.2 \
  /nix/store/j39fdb9m3203rckjfys1flqq3pwrpkji-python3.13-cprint-1.2.2-dist \
  /nix/store/04xyp6f12ahrjx5495z6ykikkr92ga8x-python3.14-cprint-1.2.2 \
  /nix/store/liz5fcznjlv08ns4cipri0f1i729lpql-python3.14-cprint-1.2.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502043-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sxribnf29gslbrszi841n5pgp9fi37zz-jwt_tool-2.3.0 \
  /nix/store/wjr4506v725ppb4kllk695a4bbky2lvg-python3.13-cprint-1.2.2 \
  /nix/store/ljcswnkl66hn7ss8n5vmxfasjdqz6v15-python3.13-cprint-1.2.2-dist \
  /nix/store/wcllljwh3xcgh9xl11bx8028rx2vmmbq-python3.14-cprint-1.2.2 \
  /nix/store/ixxdv1v1f24ckl8509chwjvp8q5csvw8-python3.14-cprint-1.2.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502043-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/010jaf2bmba7hljg4ymld0fqbavdc5pb-jwt_tool-2.3.0 \
  /nix/store/0g4di1kpzk01xvy0nknw30qifpp5nfj6-python3.13-cprint-1.2.2 \
  /nix/store/s2gkjpbk8qa9gblfipcj3fj23d99v639-python3.13-cprint-1.2.2-dist \
  /nix/store/9y208kbyk2c5pn1shsl4fkn72yg8pqin-python3.14-cprint-1.2.2 \
  /nix/store/pnjnhshma6dpnz6x20sj8dccxqjxrin0-python3.14-cprint-1.2.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- jwt_tool
- python313Packages.cprint
- python313Packages.cprint.dist
- python314Packages.cprint
- python314Packages.cprint.dist

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- jwt_tool
- python313Packages.cprint
- python313Packages.cprint.dist
- python314Packages.cprint
- python314Packages.cprint.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- jwt_tool
- python313Packages.cprint
- python313Packages.cprint.dist
- python314Packages.cprint
- python314Packages.cprint.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- jwt_tool
- python313Packages.cprint
- python313Packages.cprint.dist
- python314Packages.cprint
- python314Packages.cprint.dist
