From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.quart-schema: 0.24.0 -> 0.25.0
Date: Fri, 23 Oct 2026 01:25:36 +0000
Message-ID: <560199.c6355143220@nixpkgs.nixlore.dev>
In-Reply-To: <560199@nixpkgs.nixlore.dev>
References: <560199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560199#issuecomment-6355143220
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 560199`
Commit: [`d33692c801dde6a95e4fc98201aebf790a07d503`](https://github.com/NixOS/nixpkgs/commit/d33692c801dde6a95e4fc98201aebf790a07d503) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d33692c801dde6a95e4fc98201aebf790a07d503..pull/560199/head))
Merge: [`5b4f30f7f5b7b445c749888233e84bfcbb8b0c43`](https://github.com/NixOS/nixpkgs/commit/5b4f30f7f5b7b445c749888233e84bfcbb8b0c43)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39883584127/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7w1qhgsy6w354kpk020ldyzra26dvfi0-python3.13-quart-schema-0.25.0 \
  /nix/store/55sfl71dzas432k0k4kyfrchj93xpdyp-python3.14-quart-schema-0.25.0 \
  /nix/store/mczxl405s2ndd9sxaf4mlj9rx5n03gcx-python3.13-quart-schema-0.25.0-dist \
  /nix/store/gg579dgw0icyglan4l7yvlyihrhq5lwx-python3.14-quart-schema-0.25.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b4sfrj1sck9qvs869hcqdpx91kj59kcy-python3.14-quart-schema-0.25.0-dist \
  /nix/store/vjq2nbjvg3hlpsikxcf1c7lfzksp9ra5-python3.13-quart-schema-0.25.0 \
  /nix/store/89ggkw63i5ghbrj2z7llig5hk1qr23y1-python3.13-quart-schema-0.25.0-dist \
  /nix/store/4qf46s03f6hrr881lpyjzhmqxadx6s35-python3.14-quart-schema-0.25.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3315mm2998lxyr185h1wv9yfa0bwhv2j-python3.14-quart-schema-0.25.0-dist \
  /nix/store/3375qddd63yy7rv46mgqfbivmmjvj54i-python3.14-quart-schema-0.25.0 \
  /nix/store/gzqz0jbd7jvmkc451dk3j0r4scz76s3y-python3.13-quart-schema-0.25.0-dist \
  /nix/store/hjc3bxhwhvrnzxzwn9i3yr9nxr1827yn-python3.13-quart-schema-0.25.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.quart-schema
- python313Packages.quart-schema

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.quart-schema
- python313Packages.quart-schema

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.quart-schema
- python314Packages.quart-schema
