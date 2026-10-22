From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntpsec: 1.2.5 -> 1.2.6
Date: Thu, 22 Oct 2026 13:49:04 +0000
Message-ID: <577360.c6342388656@nixpkgs.nixlore.dev>
In-Reply-To: <577360@nixpkgs.nixlore.dev>
References: <577360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577360#issuecomment-6342388656
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 577360`
Commit: [`26ecd1576dd95ff1422343a4ebab2c51046c4581`](https://github.com/NixOS/nixpkgs/commit/26ecd1576dd95ff1422343a4ebab2c51046c4581) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/26ecd1576dd95ff1422343a4ebab2c51046c4581..pull/577360/head))
Merge: [`2cbcf2c9919ddbd49fc690d77fab46f072843be7`](https://github.com/NixOS/nixpkgs/commit/2cbcf2c9919ddbd49fc690d77fab46f072843be7)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/39789741982/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/mscdgy9yhwsprzp5k85qpagd5vj9x58w-ntpsec-1.2.6-doc \
  /nix/store/db7jap6lgp5yz7z28swrf91bvi40q7ik-ntpsec-1.2.6-man \
  /nix/store/qcvlw33hdv5dviwya9b2lv8cjhipjplb-ntpsec-1.2.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/vsd3gb1xh7rps4lbziwcqyfj5ixs7n5r-ntpsec-1.2.6-man \
  /nix/store/8f6qz5abp3i65d0crmadvwd6m86lhq5b-ntpsec-1.2.6 \
  /nix/store/l5xsfl869k8hwv4sh5x10cw2sm0rgqrg-ntpsec-1.2.6-doc
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ntpsec

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ntpsec
