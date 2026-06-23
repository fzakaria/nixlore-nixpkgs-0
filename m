From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.blasthttp: init at 0.9.0, python3Packages.badsecrets: 0.13.47 -> 1.2.0
Date: Tue, 23 Jun 2026 03:00:30 +0000
Message-ID: <534422.c4775190987@nixpkgs.nixlore.dev>
In-Reply-To: <534422@nixpkgs.nixlore.dev>
References: <534422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534422#issuecomment-4775190987
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 534422`
Commit: [`58d3a3af3a3d920cc99ff5269d299012ab124181`](https://github.com/NixOS/nixpkgs/commit/58d3a3af3a3d920cc99ff5269d299012ab124181) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/58d3a3af3a3d920cc99ff5269d299012ab124181..pull/534422/head))
Merge: [`aca3fc85e506c17dd6ab6c347aa88fd1032d4b1b`](https://github.com/NixOS/nixpkgs/commit/aca3fc85e506c17dd6ab6c347aa88fd1032d4b1b)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27998732046/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/pmkxn3b3bfgj55mmx988n7vdzji22yw6-python3.14-badsecrets-1.2.0-dist \
  /nix/store/6a5zrlrvqlnbwpnzdci39l403zbrrvv3-python3.13-badsecrets-1.2.0-dist \
  /nix/store/rxk6h4zzshikpx8qq2f9da2jgxg0q29m-python3.13-badsecrets-1.2.0 \
  /nix/store/426mcgg2r0lznj4zgn7xxhgnng54a67v-python3.14-badsecrets-1.2.0 \
  /nix/store/fnfa3zd62b6vxmmlv21s38qlwf3j3qpq-python3.13-blasthttp-0.9.0 \
  /nix/store/36ynpp0brd6ixlgs82gf6spnxs6p4cqq-python3.13-blasthttp-0.9.0-dist \
  /nix/store/3x7sq0p2dadqs9lf54370693dwchpkzm-python3.14-blasthttp-0.9.0-dist \
  /nix/store/xkdfrdjr5m840pfsj0hz750fdlgz4crb-python3.14-blasthttp-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/43xvmx3sf2xf9qxqxf44kcndj610avar-python3.14-badsecrets-1.2.0 \
  /nix/store/lxacy5gk8ylc3npy3qdrcyvmzd1m0afs-python3.13-badsecrets-1.2.0 \
  /nix/store/rdsghaz6caa0d72mxag5277sa2yilw2r-python3.13-blasthttp-0.9.0-dist \
  /nix/store/0wpqbxph1hcl6a20cf3m23q5a3fp2xjb-python3.14-blasthttp-0.9.0 \
  /nix/store/5j85m7nvk1vn1v4ymlpa2a65j1sbahlw-python3.14-badsecrets-1.2.0-dist \
  /nix/store/6jrwza6xwq0mf1fwk2njgfah4dqh2y73-python3.13-blasthttp-0.9.0 \
  /nix/store/54x716wn7w3lzpr94r4f4sbpfwvzaj9h-python3.13-badsecrets-1.2.0-dist \
  /nix/store/kxjyshm3vr91h37p5pc2mgydgpqmk3px-python3.14-blasthttp-0.9.0-dist
```
---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- badsecrets (python313Packages.badsecrets)
- python313Packages.blasthttp
- python314Packages.badsecrets
- python314Packages.blasthttp

---
### `aarch64-linux`
:white_check_mark: 4 packages built:

- badsecrets (python313Packages.badsecrets)
- python313Packages.blasthttp
- python314Packages.badsecrets
- python314Packages.blasthttp

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 4 packages failed to build:

- badsecrets (python313Packages.badsecrets)
- python313Packages.blasthttp
- python314Packages.badsecrets
- python314Packages.blasthttp

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 4 packages failed to build:

- badsecrets (python313Packages.badsecrets)
- python313Packages.blasthttp
- python314Packages.badsecrets
- python314Packages.blasthttp
