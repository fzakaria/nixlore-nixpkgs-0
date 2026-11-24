From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaugePlugins.dotnet: 0.7.5 -> 0.7.7
Date: Tue, 24 Nov 2026 06:03:56 +0000
Message-ID: <592207.c7123543749@nixpkgs.nixlore.dev>
In-Reply-To: <592207@nixpkgs.nixlore.dev>
References: <592207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592207#issuecomment-7123543749
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592207`
Commit: [`12ab2a341600e80c19139d10b9635c34aa257a31`](https://github.com/NixOS/nixpkgs/commit/12ab2a341600e80c19139d10b9635c34aa257a31) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12ab2a341600e80c19139d10b9635c34aa257a31..pull/592207/head))
Merge: [`7ec286bf8826889ebddd9ee28a720475c059e27a`](https://github.com/NixOS/nixpkgs/commit/7ec286bf8826889ebddd9ee28a720475c059e27a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45336037255/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3alwdhb26jvd660gr01lr1651s9yd6vm-gauge-plugin-dotnet-0.7.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qfm4viwc3g5h7m6ky97i7935nbf4xsw0-gauge-plugin-dotnet-0.7.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rqlcp4i9zzx67yj4ca81dgiydvf8x354-gauge-plugin-dotnet-0.7.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gaugePlugins.dotnet

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gaugePlugins.dotnet

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gaugePlugins.dotnet
