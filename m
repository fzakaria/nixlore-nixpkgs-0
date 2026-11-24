From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustical: 0.19.1 -> 0.20.1
Date: Tue, 24 Nov 2026 20:52:32 +0000
Message-ID: <592664.c7144172939@nixpkgs.nixlore.dev>
In-Reply-To: <592664@nixpkgs.nixlore.dev>
References: <592664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592664#issuecomment-7144172939
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592664`
Commit: [`a978e0ffc78ccf655f9c187f6f4b2b77fb2c4e36`](https://github.com/NixOS/nixpkgs/commit/a978e0ffc78ccf655f9c187f6f4b2b77fb2c4e36) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a978e0ffc78ccf655f9c187f6f4b2b77fb2c4e36..pull/592664/head))
Merge: [`bf105b7ce1445e01b2bea88c2dae793768d5094f`](https://github.com/NixOS/nixpkgs/commit/bf105b7ce1445e01b2bea88c2dae793768d5094f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45480610908/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dx0g36ld467vjyis9qxiry5h1srm090h-rustical-0.20.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5sz96g0x3m45saifm41yaapm4mjc3nhj-rustical-0.20.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mplkdypbpyg2m9r29524nj4pnifshkvf-rustical-0.20.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rustical

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rustical

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rustical
