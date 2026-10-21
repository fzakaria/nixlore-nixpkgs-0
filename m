From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin: 2.4.20 -> 2.4.21
Date: Wed, 21 Oct 2026 00:58:10 +0000
Message-ID: <571697.c6305317504@nixpkgs.nixlore.dev>
In-Reply-To: <571697@nixpkgs.nixlore.dev>
References: <571697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571697#issuecomment-6305317504
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 571697`
Commit: [`c1ba9928bcc13b0154c2b6202e3e7db50c2ca995`](https://github.com/NixOS/nixpkgs/commit/c1ba9928bcc13b0154c2b6202e3e7db50c2ca995) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c1ba9928bcc13b0154c2b6202e3e7db50c2ca995..pull/571697/head))
Merge: [`641414b3eae61f64c60cf87942dcceb0786c61b8`](https://github.com/NixOS/nixpkgs/commit/641414b3eae61f64c60cf87942dcceb0786c61b8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39523636605/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/njaghg7ql3p30l9pi507r0llgldrmw9f-kotlin-2.4.21 \
  /nix/store/7a05x2xbk6zld15bp2zn0i4drmxdsqlk-pkl-0.32.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4nmxw7d1mv1xs6zz01zhd40fq1hca485-pkl-0.32.1 \
  /nix/store/74xx80azpg4ya199vlph27931jcdc4dv-kotlin-2.4.21
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nmgyr35n791l60zghbjn460zbfc20zpy-kotlin-2.4.21 \
  /nix/store/dx5r0xswfyn13mvna8v2vinjfih5j8a6-pkl-0.32.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- kotlin
- pkl

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- kotlin
- pkl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- kotlin
- pkl
