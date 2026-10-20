From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foundry: 1.8.4 -> 1.8.6
Date: Tue, 20 Oct 2026 06:44:51 +0000
Message-ID: <574579.c6285095234@nixpkgs.nixlore.dev>
In-Reply-To: <574579@nixpkgs.nixlore.dev>
References: <574579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574579#issuecomment-6285095234
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574579`
Commit: [`018bb15c4588b4fcb543d3d46a95f28a7b1ad498`](https://github.com/NixOS/nixpkgs/commit/018bb15c4588b4fcb543d3d46a95f28a7b1ad498) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/018bb15c4588b4fcb543d3d46a95f28a7b1ad498..pull/574579/head))
Merge: [`3a345978813fbab35734b9ec89a7d389cc00a452`](https://github.com/NixOS/nixpkgs/commit/3a345978813fbab35734b9ec89a7d389cc00a452)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39376921432/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dydpk9v70zcfxapz1hww1fcdcm2fymrc-foundry-1.8.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y2zp0p1lwp4bbkjf8i33v4l77kwck885-foundry-1.8.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cgii0qhsl5gwzj0zfd5pm9hbaq7rfwy2-foundry-1.8.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- foundry

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- foundry

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- foundry
