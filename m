From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-pooldose: 0.8.6 -> 0.9.0
Date: Sun, 29 Mar 2026 02:50:49 +0000
Message-ID: <504183.c4149289745@nixpkgs.nixlore.dev>
In-Reply-To: <504183@nixpkgs.nixlore.dev>
References: <504183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504183#issuecomment-4149289745
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504183`
Commit: [`480a5dae0de18bc69be60b36e9c991e4d0698b6a`](https://github.com/NixOS/nixpkgs/commit/480a5dae0de18bc69be60b36e9c991e4d0698b6a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/480a5dae0de18bc69be60b36e9c991e4d0698b6a..pull/504183/head))
Merge: [`96f3541605fac6a3bd374c782487a2a615e071aa`](https://github.com/NixOS/nixpkgs/commit/96f3541605fac6a3bd374c782487a2a615e071aa)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23699482068

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504183-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/igkvxxjck41n7s8k0lyr7r4dw5ndsj5d-python3.13-python-pooldose-0.9.0 \
  /nix/store/jhr49lncm3g4194225pihwgqfzjq1n2v-python3.13-python-pooldose-0.9.0-dist \
  /nix/store/fasyb851hhvgi4frswv3j7176lh783a3-python3.14-python-pooldose-0.9.0 \
  /nix/store/a68ngzag7c4q6c2qzlfl18229a5xb7by-python3.14-python-pooldose-0.9.0-dist \
  /nix/store/r279x5bag5lhss2z6mcnw4aynr6najdv-homeassistant-test-pooldose-2026.3.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504183-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0fyqpszk52q7i6hxqp0wr11003m8qb1a-python3.13-python-pooldose-0.9.0 \
  /nix/store/3kd8kscyk7lpxnvn8ni91mg96pl82qz9-python3.13-python-pooldose-0.9.0-dist \
  /nix/store/3fyfwwawknr4xamks570nb79c5695s29-python3.14-python-pooldose-0.9.0 \
  /nix/store/90c4a7a807aw220w3bn3almbz02q0cr3-python3.14-python-pooldose-0.9.0-dist \
  /nix/store/81p43n0lxaa2y6fq7l0sidz6sb0vn95x-homeassistant-test-pooldose-2026.3.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504183-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bh67igbpjqslmigjx5iaawygz0ijz3ks-python3.13-python-pooldose-0.9.0 \
  /nix/store/hl2b9wlrqb6d2c3wfz6wx3y0h1kg6i5x-python3.13-python-pooldose-0.9.0-dist \
  /nix/store/jw12w2icz8x8ccqpf3s570wfpb9y09ln-python3.14-python-pooldose-0.9.0 \
  /nix/store/8y1kqm2n6yynzfhfgyf7d38h2q03jnws-python3.14-python-pooldose-0.9.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.python-pooldose
- python313Packages.python-pooldose.dist
- python314Packages.python-pooldose
- python314Packages.python-pooldose.dist
- tests.home-assistant-component-tests.pooldose

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.python-pooldose
- python313Packages.python-pooldose.dist
- python314Packages.python-pooldose
- python314Packages.python-pooldose.dist
- tests.home-assistant-component-tests.pooldose

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.python-pooldose
- python313Packages.python-pooldose.dist
- python314Packages.python-pooldose
- python314Packages.python-pooldose.dist
