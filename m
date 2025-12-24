From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: 2.7.0 -> 2.8.0
Date: Wed, 24 Dec 2025 13:30:11 +0000
Message-ID: <473757.c3689795993@nixpkgs.nixlore.dev>
In-Reply-To: <473757@nixpkgs.nixlore.dev>
References: <473757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473757#issuecomment-3689795993
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473757  -a nixd.passthru.tests.version -a nixt.passthru.tests.pkg-config -a nixf.passthru.tests.pkg-config`
Commit: [`92580347c8fd38622c65efd7478a0fb693a4e306`](https://github.com/NixOS/nixpkgs/commit/92580347c8fd38622c65efd7478a0fb693a4e306) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/92580347c8fd38622c65efd7478a0fb693a4e306..pull/473757/head))
Merge: [`201bb4a4625a1d3a11038970ee7152c1f7aa4b3f`](https://github.com/NixOS/nixpkgs/commit/201bb4a4625a1d3a11038970ee7152c1f7aa4b3f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20477458658

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473757-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5324z4zck7dc984gigkwjxwqr73nswm4-nixd-2.8.0 \
  /nix/store/9vqcx8ynqakah3kq3gy1pnj6k9vdgla3-nixd-2.8.0-test-version \
  /nix/store/107srnnzqby0saymzd3435md3dwmrvdi-nixf-diagnose-0.1.4 \
  /nix/store/kabziwz3r4p4h6bz9wy8b368x4n0dkzw-nixf-2.8.0 \
  /nix/store/p9sc8lpkw2kw017ql1gra20crjpa8iw2-nixf-2.8.0-dev \
  /nix/store/y1ggbg8dr195rfvfq9k38si87nc6lnqi-check-pkg-config-nixf \
  /nix/store/6k8km4ynk9bchwxglhsp2rfm5dpx38d6-nixt-2.8.0 \
  /nix/store/q4vpwjxkwgh58qaf97icqh6cn7lpw24c-nixt-2.8.0-dev \
  /nix/store/l7r37rdwf0sywxmxlv60ncjdxbdxx6pp-check-pkg-config-nixt
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473757-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5ibqmlpniniljmrbci7w89bxfj830vlx-nixd-2.8.0 \
  /nix/store/hpj3finxyylmbvwjb9ayl7jgb59yrcgs-nixd-2.8.0-test-version \
  /nix/store/ijawia9lmfzj191zhrc48sbvv3mp9lv4-nixf-2.8.0 \
  /nix/store/6qqimyqi905ihpj42mx4h3gsxdk6vwq1-nixf-diagnose-0.1.4 \
  /nix/store/cmdffk2qx6gksdjykjvsn3f16qpsv123-nixf-2.8.0-dev \
  /nix/store/227gjnwr2v24m51hh8p2hhqfaj9160pk-check-pkg-config-nixf \
  /nix/store/3asf1bl01zlj3k8v1i15fapjvlijs5c1-nixt-2.8.0 \
  /nix/store/fhrl7321bfyad90i9absd8y8zdh7c5v0-nixt-2.8.0-dev \
  /nix/store/1ay9chci8rylcd8nmvvyic788rwcz389-check-pkg-config-nixt
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473757-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qcz7y460673v9687ymfc25jk25vghhjp-nixd-2.8.0 \
  /nix/store/smdx8dj1jsgv2i3r0nailpxc3l38xvnr-nixd-2.8.0-test-version \
  /nix/store/i6ny8f8qsbs6xq3bw4xjp9aqzxcm652m-nixf-diagnose-0.1.4 \
  /nix/store/rznr2n3ci6mvqd66h0i2rdiqpcw2dfrn-nixf-2.8.0 \
  /nix/store/7w8lx9hmv8imq21g2mar9c13nnj70xlh-nixf-2.8.0-dev \
  /nix/store/68y605ali8n6lnsf2vypxfk0bbhfk43k-check-pkg-config-nixf \
  /nix/store/1h0ph44w809p4flpi7ip0h0q7dy210ai-nixt-2.8.0 \
  /nix/store/5myxp0rx7kwg2my83fnbm4lymiz5mr9f-nixt-2.8.0-dev \
  /nix/store/yzcc2sx5lb9r79467fhnim7bc8mbznrb-check-pkg-config-nixt
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473757-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/82rjpq2f5jgbyn1db13kxjxq86jdryzd-nixd-2.8.0 \
  /nix/store/yf7bsqaa3waivnpshf2yxn536raqvmbv-nixd-2.8.0-test-version \
  /nix/store/q7jabg9kwhg0jlihf19mzrzjb1rf7jw0-nixf-2.8.0 \
  /nix/store/g1czg96avf0jba4izz191mj1fs9d194h-nixf-diagnose-0.1.4 \
  /nix/store/wqwa93pwanf23kx87dhqlhjqr3lll46z-nixf-2.8.0-dev \
  /nix/store/l25b804im0j7sa9f958s8rs6g67vp99d-check-pkg-config-nixf \
  /nix/store/a3zrsciajs8xm6qhww6rgs638f96gz3w-nixt-2.8.0 \
  /nix/store/rm9czc9bg4rn3nkgbj4hsn85pzvidw1n-nixt-2.8.0-dev \
  /nix/store/h61n26xnp79w48231dh7dx07as1fr25f-check-pkg-config-nixt
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- nixd
- nixd.passthru.tests.version
- nixf
- nixf-diagnose
- nixf.dev
- nixf.passthru.tests.pkg-config
- nixt
- nixt.dev
- nixt.passthru.tests.pkg-config

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- nixd
- nixd.passthru.tests.version
- nixf
- nixf-diagnose
- nixf.dev
- nixf.passthru.tests.pkg-config
- nixt
- nixt.dev
- nixt.passthru.tests.pkg-config

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 9 packages built:

- nixd
- nixd.passthru.tests.version
- nixf
- nixf-diagnose
- nixf.dev
- nixf.passthru.tests.pkg-config
- nixt
- nixt.dev
- nixt.passthru.tests.pkg-config

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 9 packages built:

- nixd
- nixd.passthru.tests.version
- nixf
- nixf-diagnose
- nixf.dev
- nixf.passthru.tests.pkg-config
- nixt
- nixt.dev
- nixt.passthru.tests.pkg-config
