From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npkill: 0.12.2-1 -> 1.0.0
Date: Tue, 24 Nov 2026 20:53:10 +0000
Message-ID: <592594.c7144187269@nixpkgs.nixlore.dev>
In-Reply-To: <592594@nixpkgs.nixlore.dev>
References: <592594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592594#issuecomment-7144187269
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592594`
Commit: [`c4a196dde477e782e2a5f6218e03931db3a1b94c`](https://github.com/NixOS/nixpkgs/commit/c4a196dde477e782e2a5f6218e03931db3a1b94c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c4a196dde477e782e2a5f6218e03931db3a1b94c..pull/592594/head))
Merge: [`314c3dcee4236fccc3f15d9eda1e5f13d838030c`](https://github.com/NixOS/nixpkgs/commit/314c3dcee4236fccc3f15d9eda1e5f13d838030c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45481829514/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9gvhwy1vfn7h293nnx5frk82zvp1hym5-npkill-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4xq018mxv5ysn5x1587glwikb9fmaqrc-npkill-1.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rqn4drfxv2h72x18a3471pc1x6m2160c-npkill-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- npkill

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- npkill

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- npkill
