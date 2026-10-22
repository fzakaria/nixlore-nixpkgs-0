From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arouteserver: 1.23.2 -> 1.24.0
Date: Thu, 22 Oct 2026 04:26:14 +0000
Message-ID: <566018.c6332682768@nixpkgs.nixlore.dev>
In-Reply-To: <566018@nixpkgs.nixlore.dev>
References: <566018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566018#issuecomment-6332682768
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566018`
Commit: [`6e24519b7746d64b6af534eb0a9b55227db8823b`](https://github.com/NixOS/nixpkgs/commit/6e24519b7746d64b6af534eb0a9b55227db8823b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6e24519b7746d64b6af534eb0a9b55227db8823b..pull/566018/head))
Merge: [`c1c78b7d99b08ae984b3611e0431206b9ff1103e`](https://github.com/NixOS/nixpkgs/commit/c1c78b7d99b08ae984b3611e0431206b9ff1103e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39721716697/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r9qllhrdcbs0iandw9ahi4dn0dr7yhay-python3.14-arouteserver-1.24.0 \
  /nix/store/sxm9dh9s940hxps1pj7cwfp87ykxm7g9-python3.14-arouteserver-1.24.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m1950lyn3hirpjdgkcmz340y0q6bp802-python3.14-arouteserver-1.24.0-dist \
  /nix/store/p91mqmw8z3f8zv9qbnqrxxbs0pzscxs3-python3.14-arouteserver-1.24.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/59w4q365bgg0vl4d4g2axc1ql7yskz9s-python3.14-arouteserver-1.24.0-dist \
  /nix/store/mrd0w3cxyqfxgg4jids75cp4pnmgl2sj-python3.14-arouteserver-1.24.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- arouteserver

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- arouteserver

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- arouteserver
