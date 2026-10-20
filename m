From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swt: 4.34 -> 4.41
Date: Tue, 20 Oct 2026 23:34:52 +0000
Message-ID: <482179.c6304207079@nixpkgs.nixlore.dev>
In-Reply-To: <482179@nixpkgs.nixlore.dev>
References: <482179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482179#issuecomment-6304207079
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 482179`
Commit: [`3a703cfc99821f4471da807841a78cfd913c68d2`](https://github.com/NixOS/nixpkgs/commit/3a703cfc99821f4471da807841a78cfd913c68d2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a703cfc99821f4471da807841a78cfd913c68d2..pull/482179/head))
Merge: [`497462a4e0e1cadf6fb3fc55f6ef9f5b41eaccc1`](https://github.com/NixOS/nixpkgs/commit/497462a4e0e1cadf6fb3fc55f6ef9f5b41eaccc1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39513699254/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hmicnvz5zzd9kqr7hrq3vaba8b1yg485-biglybt-4.1.0.0 \
  /nix/store/3383gqsn8csb1ksyz78xbs1bcyb3jkhg-ipscan-3.9.3 \
  /nix/store/ayw4d04kqxffmxznp2k7jqw8x4a44c4x-swt-4.41 \
  /nix/store/0ha645askrz85k0vprb17iwjsvpnadis-dataexplorer-4.0.7 \
  /nix/store/zgihpaqpl2ac0n340217igzl348sj1kn-tuxguitar-2.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d7wa06zv21wpdic2qnq4fvmy49whzcnc-swt-4.41 \
  /nix/store/ka7xsg51si2vf5jwsb45hzv1b14l8rv1-tuxguitar-2.0.1 \
  /nix/store/nv8d7rfmkasqnnfsx825404vqcw16gn1-biglybt-4.1.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bxpnnld9nwvcqd7s3x5awdlrvic4khsk-tuxguitar-2.0.1 \
  /nix/store/7285hnmz9gl4qjz70cfyqmf2x2g744gx-swt-4.41
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- biglybt
- ipscan (angryipscanner)
- swt
- tuxguitar
- dataexplorer

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- swt
- biglybt
- tuxguitar

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- swt
- tuxguitar
