From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renode: 1.17.0 -> 1.17.1
Date: Mon, 30 Nov 2026 12:08:42 +0000
Message-ID: <595523.c7278013068@nixpkgs.nixlore.dev>
In-Reply-To: <595523@nixpkgs.nixlore.dev>
References: <595523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595523#issuecomment-7278013068
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595523`
Commit: [`7535bb0271702d7713743fb735d55b84c31e872f`](https://github.com/NixOS/nixpkgs/commit/7535bb0271702d7713743fb735d55b84c31e872f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7535bb0271702d7713743fb735d55b84c31e872f..pull/595523/head))
Merge: [`7b4661a642835bbbcec9fa2a66e5c8b7c8eace90`](https://github.com/NixOS/nixpkgs/commit/7b4661a642835bbbcec9fa2a66e5c8b7c8eace90)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46413990840/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8xyfarrk8j8prlzxk1qxcx2ijz15n34f-renode-1.17.1 \
  /nix/store/59cpn9bkwlaj4x4m1cx7dqwxnd2k9haj-renode-unstable-1.17.0-unstable-2026-10-12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g7m9xi9apxajn30hdnp0sn5hn4384dsl-renode-unstable-1.17.0-unstable-2026-10-12 \
  /nix/store/413i0536i8diychy67f443mqx0m9g9sy-renode-1.17.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- renode-unstable
- renode

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- renode
- renode-unstable
