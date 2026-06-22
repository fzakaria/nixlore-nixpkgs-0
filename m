From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlyre: init at 0.9.0
Date: Mon, 22 Jun 2026 09:46:32 +0000
Message-ID: <527886.c4766983360@nixpkgs.nixlore.dev>
In-Reply-To: <527886@nixpkgs.nixlore.dev>
References: <527886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527886#issuecomment-4766983360
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 527886`
Commit: [`eb254913ac399d247f1969929bff2dda9b67f542`](https://github.com/NixOS/nixpkgs/commit/eb254913ac399d247f1969929bff2dda9b67f542) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eb254913ac399d247f1969929bff2dda9b67f542..pull/527886/head))
Merge: [`9f2ab8206d74e1c0084d0dc91010012842e995aa`](https://github.com/NixOS/nixpkgs/commit/9f2ab8206d74e1c0084d0dc91010012842e995aa)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/27943410428/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/bypcm47hj19d9cp7xh5dpgbiyibfmvrn-texlyre-0.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/9bdyrhr0g15iww1n49wzf9wvb3sya2w0-texlyre-0.8.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/vw7f9zcff05pm2jlhkd1v7gjrsm0bx4b-texlyre-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/cz05s5laml9awyn7dc8k4bmxpq40kk6s-texlyre-0.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- texlyre

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- texlyre

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- texlyre

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- texlyre
