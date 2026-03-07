From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] various: take maintenance over more figsoda's Rust packages
Date: Sat, 07 Mar 2026 02:17:11 +0000
Message-ID: <496952.c4015273631@nixpkgs.nixlore.dev>
In-Reply-To: <496952@nixpkgs.nixlore.dev>
References: <496952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496952#issuecomment-4015273631
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496952`
Commit: [`2a8be1f1a30fa80dc67ea1cb146e9e1a83c827d8`](https://github.com/NixOS/nixpkgs/commit/2a8be1f1a30fa80dc67ea1cb146e9e1a83c827d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a8be1f1a30fa80dc67ea1cb146e9e1a83c827d8..pull/496952/head))
Merge: [`e02d0c35e55075ba2a080fecc3cb4c06b8569f71`](https://github.com/NixOS/nixpkgs/commit/e02d0c35e55075ba2a080fecc3cb4c06b8569f71)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22788824240

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496952-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0hfx98say7azyv075yh26fjvzikfyp7y-csv2svg-0.2.3 \
  /nix/store/wpjc5vzl66pl65xzkszk82ycinvfg2ad-fw-2.21.0 \
  /nix/store/6rzs5bg5bq0b7dvbdjh139y77zlg4ib9-ripdrag-0.4.11 \
  /nix/store/5fjw012p1i0bwnbk9gl7vhmfppmkq12h-rust-code-analysis-0.0.25 \
  /nix/store/8n08b1b1g78mxhbl7sr158f18rw244mx-rust-script-0.36.0 \
  /nix/store/k3ibrnhm6v19hfmybymbrfh6i4ccd856-rustywind-0.24.3 \
  /nix/store/77zpllf5y5xdczq2z3m9z5camahwkk6d-safecloset-1.4.2 \
  /nix/store/nyx7vifn6civv542d7jmcggixhsl2h64-simple-http-server-0.6.14 \
  /nix/store/6diwq8www267y99kbkqxnwk6h66i4fc9-ssh-openpgp-auth-0.2.3 \
  /nix/store/6wkara8zs6ak0k57i5281228wrb80l0q-sshd-openpgp-auth-0.3.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496952-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fzq56rkgchl5z2444bs41s50p2a3dvyh-csv2svg-0.2.3 \
  /nix/store/fx7821fcz7xkfbvnpsvkb8il7qfpzf2a-fw-2.21.0 \
  /nix/store/1nk0i1nw2c7gp9nnng713wb35lrxmn6p-ripdrag-0.4.11 \
  /nix/store/v6ibh0w7a3ajarqa9dahkxm4byz5ysn3-rust-code-analysis-0.0.25 \
  /nix/store/lr7ci34img6y9xsah3yj876hc9zfzx8c-rust-script-0.36.0 \
  /nix/store/93iqbc6znlkdzw70yc81j4wda8aa8rgd-rustywind-0.24.3 \
  /nix/store/s9hr4mghwk8821ark6767b5ajv3qlf81-safecloset-1.4.2 \
  /nix/store/4sd58ldkcivq780rxcpr9pj5gqz4hyc9-simple-http-server-0.6.14 \
  /nix/store/idn6ir56l75shnmgka6l9gvpi4lrab4c-ssh-openpgp-auth-0.2.3 \
  /nix/store/kr3mzivzjqjn1ysjgdszddy59wrw2ipk-sshd-openpgp-auth-0.3.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-496952-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jmi487jplq68pqjdpsbxdf629d9y3bmn-csv2svg-0.2.3 \
  /nix/store/7i6g0qplggqx3kkph8471b1r9k0whfmw-fw-2.21.0 \
  /nix/store/d8r28kgkxyssnv9af46jyw99gi7rn7gc-ripdrag-0.4.11 \
  /nix/store/qa7j4lw5yzxy718d3q0gy0xpi55xyf7n-rust-code-analysis-0.0.25 \
  /nix/store/ag79r8bw5iq59264y6dxhw1bcl2yh0nn-rust-script-0.36.0 \
  /nix/store/jnqf9w8x2nij6niw2haqg2hqkxrffvz2-rustywind-0.24.3 \
  /nix/store/cn11x4ylxzr1wpqvibdlbahifzxhb367-safecloset-1.4.2 \
  /nix/store/cdnj9zi4rwv4nq6chkp708h6s6h3jmsb-simple-http-server-0.6.14 \
  /nix/store/00nnvy7s84dchrnla6x60sywzm2zlnnl-ssh-openpgp-auth-0.2.3 \
  /nix/store/k3ya6229n38v2hmk3y8kg6ws0wfqcdw7-sshd-openpgp-auth-0.3.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-496952-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/play5aqxzj6ndybaw9mlqb8p80xn6xqj-csv2svg-0.2.3 \
  /nix/store/d2majpl6gg3bikff1l3xl8xwra2c1lpg-fw-2.21.0 \
  /nix/store/nnbksbj9javnw22ncrd80zpwm5m39z4k-ripdrag-0.4.11 \
  /nix/store/nq2r959m47py11l4yq7a8prl0jxkxnzw-rust-code-analysis-0.0.25 \
  /nix/store/75bmhnvla2icpzl4ri043jw2cnfaz5i0-rust-script-0.36.0 \
  /nix/store/vx4pqv86vbgz4ykcqs47rbw4wy29wwm5-rustywind-0.24.3 \
  /nix/store/d79bzg7hcmsq27kwr9y5m8igwhmq0dz3-safecloset-1.4.2 \
  /nix/store/gzicmv3ihy39559hsrms1fzgfw7s4h9r-simple-http-server-0.6.14 \
  /nix/store/nklzvia1f9jpywcscb0hbzmlnzxvg6bm-ssh-openpgp-auth-0.2.3 \
  /nix/store/m3xxysxqivf4gvg651qj8cyrjdssagfj-sshd-openpgp-auth-0.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- csv2svg
- fw
- ripdrag
- rust-code-analysis
- rust-script
- rustywind
- safecloset
- simple-http-server
- ssh-openpgp-auth
- sshd-openpgp-auth

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- csv2svg
- fw
- ripdrag
- rust-code-analysis
- rust-script
- rustywind
- safecloset
- simple-http-server
- ssh-openpgp-auth
- sshd-openpgp-auth

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 10 packages built:

- csv2svg
- fw
- ripdrag
- rust-code-analysis
- rust-script
- rustywind
- safecloset
- simple-http-server
- ssh-openpgp-auth
- sshd-openpgp-auth

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 10 packages built:

- csv2svg
- fw
- ripdrag
- rust-code-analysis
- rust-script
- rustywind
- safecloset
- simple-http-server
- ssh-openpgp-auth
- sshd-openpgp-auth
