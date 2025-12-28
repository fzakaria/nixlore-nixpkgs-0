From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.helium: init at 5.1.2
Date: Sun, 28 Dec 2025 21:07:56 +0000
Message-ID: <474865.c3695050229@nixpkgs.nixlore.dev>
In-Reply-To: <474865@nixpkgs.nixlore.dev>
References: <474865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474865#issuecomment-3695050229
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474865`
Commit: [`2bbe0ffe70da3c9e0aca5a3a3c19f46e614f0fe5`](https://github.com/NixOS/nixpkgs/commit/2bbe0ffe70da3c9e0aca5a3a3c19f46e614f0fe5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2bbe0ffe70da3c9e0aca5a3a3c19f46e614f0fe5..pull/474865/head))
Merge: [`fb862c09a498f5b0caecde380ebb086b8850c0a0`](https://github.com/NixOS/nixpkgs/commit/fb862c09a498f5b0caecde380ebb086b8850c0a0)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/20559457323

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474865-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/0g7c2r6xadcqys3gc9q6gxazqd3fkkp7-python3.12-helium-5.1.2 \
  /nix/store/hd2s13x0a3q7h25f6i9bvc4v51ygvk3q-python3.12-helium-5.1.2-dist \
  /nix/store/1dpjhm9sxg22bjcv57a5bg48qbjkfab6-python3.13-helium-5.1.2 \
  /nix/store/871cbbqrw76i9cz98nbcbd0qrcvbvn8d-python3.13-helium-5.1.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474865-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/k0m7bgfay3d8mzbyrc9bigm51mihpxix-python3.12-helium-5.1.2 \
  /nix/store/095ldwjaw8lfh2vcg5w0z570wg4dbnrx-python3.12-helium-5.1.2-dist \
  /nix/store/rl7lin5ii21viyn67srv4x0nhxdqczgk-python3.13-helium-5.1.2 \
  /nix/store/hh5vmnrhbd814isj6j8wd6ajajn39rnf-python3.13-helium-5.1.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474865-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/5402lazdnc48rzlz257r35yh6k9vx97s-python3.12-helium-5.1.2 \
  /nix/store/3sccv7fazk4gxnwg6g16mznqxj3p8p82-python3.12-helium-5.1.2-dist \
  /nix/store/pbvc9p240m151gp24jzlnphvvcvdrr30-python3.13-helium-5.1.2 \
  /nix/store/mdpv8bs7dyh3bj4phnpf2l9j6qcnfy6q-python3.13-helium-5.1.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474865-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/paz2h29chfcfqrkykdib6rx6mh6p75ph-python3.12-helium-5.1.2 \
  /nix/store/8r44p8dh21nw43yv2h44zmf93rr6aifw-python3.12-helium-5.1.2-dist \
  /nix/store/dljwqbpwh5s01s5y1x5zwhw3fqa8z8fa-python3.13-helium-5.1.2 \
  /nix/store/582ysb9jny29ckzhbqrlnvqi0yd39kkd-python3.13-helium-5.1.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.helium
- python312Packages.helium.dist
- python313Packages.helium
- python313Packages.helium.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.helium
- python312Packages.helium.dist
- python313Packages.helium
- python313Packages.helium.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python312Packages.helium
- python312Packages.helium.dist
- python313Packages.helium
- python313Packages.helium.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python312Packages.helium
- python312Packages.helium.dist
- python313Packages.helium
- python313Packages.helium.dist
