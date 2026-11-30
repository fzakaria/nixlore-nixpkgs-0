From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: 2.10.0 -> 2.10.1
Date: Mon, 30 Nov 2026 00:33:02 +0000
Message-ID: <595096.c7265367870@nixpkgs.nixlore.dev>
In-Reply-To: <595096@nixpkgs.nixlore.dev>
References: <595096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595096#issuecomment-7265367870
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595096`
Commit: [`bd1a9921ef4841fdeb3312cd666da6ef04f08d7d`](https://github.com/NixOS/nixpkgs/commit/bd1a9921ef4841fdeb3312cd666da6ef04f08d7d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bd1a9921ef4841fdeb3312cd666da6ef04f08d7d..pull/595096/head))
Merge: [`bc0434464921b2a94ceba4fd2d3144f606cfcaba`](https://github.com/NixOS/nixpkgs/commit/bc0434464921b2a94ceba4fd2d3144f606cfcaba)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46328247902/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k5m3w6rbcnfbb66g8zp3krxq5kngd3r8-fluxcd-2.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/msv303l62nnbfs94zgqjmhdlhfdyw8sn-fluxcd-2.10.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yx7apfcp1di1rhdmb21cxa0mxfg0whw1-fluxcd-2.10.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fluxcd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fluxcd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fluxcd
