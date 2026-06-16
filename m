From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.claude-agent-sdk: add dependency on sniffio
Date: Tue, 16 Jun 2026 14:47:34 +0000
Message-ID: <532319.c4720058875@nixpkgs.nixlore.dev>
In-Reply-To: <532319@nixpkgs.nixlore.dev>
References: <532319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532319#issuecomment-4720058875
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 532319`
Commit: [`b8808c3da9b30406a888b18735230f75e7378a79`](https://github.com/NixOS/nixpkgs/commit/b8808c3da9b30406a888b18735230f75e7378a79) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b8808c3da9b30406a888b18735230f75e7378a79..pull/532319/head))
Merge: [`cff2ebea8b74ebe69fff164c903d578805231d01`](https://github.com/NixOS/nixpkgs/commit/cff2ebea8b74ebe69fff164c903d578805231d01)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27624282603/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xc0pr4sj0pp3q6a1mjfm3wdnyk7wrl7w-python3.13-claude-agent-sdk-0.2.101 \
  /nix/store/glx51wrfb4drviyaryh4ghld9rivqygw-python3.14-claude-agent-sdk-0.2.101 \
  /nix/store/c2cwzpxcb2qd1s34244rpkxjhbdx6nx7-pentestgpt-1.0.0-dist \
  /nix/store/s543zyrlbn4r0d31xykhsdiaqrj70fdl-python3.14-claude-agent-sdk-0.2.101-dist \
  /nix/store/y8y79m72cwz1i0bkc3j4p94121i1im28-python3.13-claude-agent-sdk-0.2.101-dist \
  /nix/store/shpksva3kfykba1qpvzhfcrlhqag7g36-pentestgpt-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ai29p6sgrmhqdnrydmgrd081gd3hrm85-python3.14-claude-agent-sdk-0.2.101 \
  /nix/store/nkhflx8wf118669s3770b2n7nl7lvqqi-pentestgpt-1.0.0 \
  /nix/store/k19q00wdcx9k83ahqwcz6lcxwc5fjhca-python3.13-claude-agent-sdk-0.2.101 \
  /nix/store/5l0k0rqsrc9vm0fs4sb4p2i46s4ii7ny-python3.13-claude-agent-sdk-0.2.101-dist \
  /nix/store/5dz9qf4mr415gfs80mi2gsyycq9bcihn-pentestgpt-1.0.0-dist \
  /nix/store/lym97s3h1rj9jxizym1lvhlhmf06ly32-python3.14-claude-agent-sdk-0.2.101-dist
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/14dy3vm5ck2gk49yj8yjnmsjx1yxkd3x-python3.14-claude-agent-sdk-0.2.101 \
  /nix/store/wslpspcr5ldamhnr3a4dr4n9rhk507yd-python3.13-claude-agent-sdk-0.2.101-dist \
  /nix/store/laqirsqvzs3f5r08qms737jhj9ifnf4r-pentestgpt-1.0.0-dist \
  /nix/store/m9y9y0b1473fn39ya8v8x74gxyycjqk6-pentestgpt-1.0.0 \
  /nix/store/vq1w1spxjzgwisyh41ipg0xb61y6p3qg-python3.13-claude-agent-sdk-0.2.101 \
  /nix/store/b8b77d45fclrsa1r90scq7dkna4nzwxf-python3.14-claude-agent-sdk-0.2.101-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/sp5zc56bl1rfi89w7id3h04lfaapn882-python3.13-claude-agent-sdk-0.2.101 \
  /nix/store/cghnl889rb34knfivm9zmw7l9l4wpd7a-pentestgpt-1.0.0 \
  /nix/store/zxmgik3z104km5m1y88s0kgqvw8pq2z0-python3.14-claude-agent-sdk-0.2.101-dist \
  /nix/store/vasv9r9j55l73zfvqng093b31bapcakh-python3.14-claude-agent-sdk-0.2.101 \
  /nix/store/sdalnb0hmvg9xq7p3d30bzijnzzdiapx-pentestgpt-1.0.0-dist \
  /nix/store/cz4rj11lvnhm4sandjbxbghaj81p5ccl-python3.13-claude-agent-sdk-0.2.101-dist
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- pentestgpt
- python313Packages.claude-agent-sdk
- python314Packages.claude-agent-sdk

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- pentestgpt
- python313Packages.claude-agent-sdk
- python314Packages.claude-agent-sdk

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- pentestgpt
- python313Packages.claude-agent-sdk
- python314Packages.claude-agent-sdk

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- pentestgpt
- python313Packages.claude-agent-sdk
- python314Packages.claude-agent-sdk
