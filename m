From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bangla: 0.0.5 -> 0.0.6
Date: Fri, 23 Oct 2026 11:25:21 +0000
Message-ID: <553233.c6363786098@nixpkgs.nixlore.dev>
In-Reply-To: <553233@nixpkgs.nixlore.dev>
References: <553233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553233#issuecomment-6363786098
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 553233`
Commit: [`1a380c3e2f6a8fce52ad6d80cc8da3f463d99039`](https://github.com/NixOS/nixpkgs/commit/1a380c3e2f6a8fce52ad6d80cc8da3f463d99039) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a380c3e2f6a8fce52ad6d80cc8da3f463d99039..pull/553233/head))
Merge: [`8a78b8c9e10e64aff9fae2839cf2849df896b488`](https://github.com/NixOS/nixpkgs/commit/8a78b8c9e10e64aff9fae2839cf2849df896b488)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39943749375/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xqabnj3h59yrv3p1c2jv4863grmr5as8-python3.13-bangla-0.0.6-dist \
  /nix/store/ap31x83c286isbar38d14i0idzfb280m-python3.14-bangla-0.0.6 \
  /nix/store/2j2i61ws9kr2xpqawl902wcpih2iqwqf-python3.14-bangla-0.0.6-dist \
  /nix/store/nf63llhz4ivhyz500d5p3nxnnbra1j15-python3.13-bangla-0.0.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p9rz7g8nxnfxrhr8i85wak3k605ljv4x-python3.14-bangla-0.0.6 \
  /nix/store/d2vrk6pdr0pyfyhvjgamiz2mzm38lxis-python3.14-bangla-0.0.6-dist \
  /nix/store/7rkk2aha0cfl1a0gs3vfnqxcn35wqikf-python3.13-bangla-0.0.6-dist \
  /nix/store/vnybpxl3m707vpcgaxjih5wkz9rz0q8i-python3.13-bangla-0.0.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2khzz2c7clbb5mp7clhivcd8lj7g0xp4-python3.14-bangla-0.0.6-dist \
  /nix/store/470qar0ixmhdcybnqhrnjh0isypk363f-python3.13-bangla-0.0.6-dist \
  /nix/store/qlvscds7ycs54za9v5r7bmrjg1kpih11-python3.14-bangla-0.0.6 \
  /nix/store/xcjasvp4x22wp7nhqlmq8n2jsqa80n1c-python3.13-bangla-0.0.6
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.bangla
- python314Packages.bangla

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.bangla
- python314Packages.bangla

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.bangla
- python314Packages.bangla
