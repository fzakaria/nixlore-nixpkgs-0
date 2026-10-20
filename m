From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] konbucase: 4.5.1 -> 5.0.0
Date: Tue, 20 Oct 2026 06:55:51 +0000
Message-ID: <574247.c6285248711@nixpkgs.nixlore.dev>
In-Reply-To: <574247@nixpkgs.nixlore.dev>
References: <574247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574247#issuecomment-6285248711
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574247`
Commit: [`05bcdc48e84c69b123a484cd7f4866cd95fdd970`](https://github.com/NixOS/nixpkgs/commit/05bcdc48e84c69b123a484cd7f4866cd95fdd970) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/05bcdc48e84c69b123a484cd7f4866cd95fdd970..pull/574247/head))
Merge: [`abf9b087e696ddcdba0af1b855f3c7b64e0d355a`](https://github.com/NixOS/nixpkgs/commit/abf9b087e696ddcdba0af1b855f3c7b64e0d355a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39381659704/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/idf499ld3craza8vdsa2larvyv2a4r64-konbucase-5.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wrjgrnr3r124zld57m7qxf5r180dsx48-konbucase-5.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- konbucase

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- konbucase

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
