From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shiru: 6.10.0 -> 6.10.1
Date: Sat, 21 Nov 2026 21:46:58 +0000
Message-ID: <591449.c7069716210@nixpkgs.nixlore.dev>
In-Reply-To: <591449@nixpkgs.nixlore.dev>
References: <591449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591449#issuecomment-7069716210
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591449`
Commit: [`4797fbd827442da4f5cbd20cbaa0449e217d14bc`](https://github.com/NixOS/nixpkgs/commit/4797fbd827442da4f5cbd20cbaa0449e217d14bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4797fbd827442da4f5cbd20cbaa0449e217d14bc..pull/591449/head))
Merge: [`5641659cdcd14f725f571cd09e0be8f08e5d63df`](https://github.com/NixOS/nixpkgs/commit/5641659cdcd14f725f571cd09e0be8f08e5d63df)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44952607272/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2gcyqwl2fcmqdw3c29qp4xhghd0nrjr5-shiru-6.10.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shiru

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- shiru
