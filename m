From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] amule: 3.0.1 -> 3.1.0; amule-api: init
Date: Thu, 01 Oct 2026 17:21:51 +0000
Message-ID: <568736.c5936730002@nixpkgs.nixlore.dev>
In-Reply-To: <568736@nixpkgs.nixlore.dev>
References: <568736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568736#issuecomment-5936730002
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 568736`
Commit: [`e7ed83001549e3445527920518bda4bc4fdef43f`](https://github.com/NixOS/nixpkgs/commit/e7ed83001549e3445527920518bda4bc4fdef43f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e7ed83001549e3445527920518bda4bc4fdef43f..pull/568736/head))
Merge: [`8c24a4a2c662a0bf4ddf82aa2e2c45738cce40d4`](https://github.com/NixOS/nixpkgs/commit/8c24a4a2c662a0bf4ddf82aa2e2c45738cce40d4)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/36896309148/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/ghyywzwxrsfxgds0ngnfjqalf5vnvv2v-amule-api-3.1.0 \
  /nix/store/pfd0vskqlg1246gqxhvfkpm4gjbn1v7z-amule-web-3.1.0 \
  /nix/store/x47gg539jnwxidr26y5qp7bp7clny553-amule-cmd-3.1.0 \
  /nix/store/hbzpnd1p0nj74lhsc63h268imvi1z12s-amule-daemon-3.1.0 \
  /nix/store/29vygi0ldf6rpcm87m70jswkzrpja3zx-amule-3.1.0 \
  /nix/store/ncsbcbbp1gxd1vnyr2xja7kis0y9i9f4-amule-gui-3.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/qrk9cw4754dd4n30wzircyrwqp01xxgd-amule-cmd-3.1.0 \
  /nix/store/mh61i1kjpsjpbiyg3vs7gwhvvqyafycs-amule-3.1.0 \
  /nix/store/09gcicgr41kxzygwk9xkyjqc1pfpw742-amule-daemon-3.1.0 \
  /nix/store/vp49ndh8li0n9fi3619i3gy0q97f39d0-amule-api-3.1.0 \
  /nix/store/p80jzawl33g5ns64x1iji6zxd19hng9r-amule-web-3.1.0 \
  /nix/store/wr51zbbsl0cqnadhinksafw8scch3z07-amule-gui-3.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/d57gmzl7wcr1hgfckkljg178wnga6if6-amule-web-3.1.0 \
  /nix/store/whnv07zdml8aqw4m3h7p3m0h5vxddg43-amule-cmd-3.1.0 \
  /nix/store/xrjapxifq3g5sqjygd5ac0qhclkhibaj-amule-daemon-3.1.0 \
  /nix/store/31hi3gwkvng8qbmc1vi08540b6wzah4n-amule-gui-3.1.0 \
  /nix/store/baxbkb0dmzl4w826i91d30sisff95k9v-amule-api-3.1.0 \
  /nix/store/r81q4vijldn13g1isxggnppcm8l6z4sa-amule-3.1.0
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 6 packages built:

- amule
- amule-daemon
- amule-gui
- amule-web
- amule-api
- amule-cmd

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 6 packages built:

- amule
- amule-daemon
- amule-gui
- amule-web
- amule-api
- amule-cmd

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- amule
- amule-api
- amule-cmd
- amule-daemon
- amule-gui
- amule-web
