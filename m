From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fava-dashboards: 2.0.2 -> 2.0.3
Date: Fri, 27 Nov 2026 22:34:11 +0000
Message-ID: <594302.c7229437246@nixpkgs.nixlore.dev>
In-Reply-To: <594302@nixpkgs.nixlore.dev>
References: <594302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594302#issuecomment-7229437246
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594302`
Commit: [`f37f21d745bab76fe9a086df77e867267871defc`](https://github.com/NixOS/nixpkgs/commit/f37f21d745bab76fe9a086df77e867267871defc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f37f21d745bab76fe9a086df77e867267871defc..pull/594302/head))
Merge: [`a2cf486241668103e5d79742c7c770411b052a14`](https://github.com/NixOS/nixpkgs/commit/a2cf486241668103e5d79742c7c770411b052a14)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46076439724/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b1g59sq071vy397mqqpngbmql5j0gliq-python3.14-fava-dashboards-2.0.3 \
  /nix/store/9m6v6ayywqgvg1ljjp93gv390f61fz24-python3.14-fava-dashboards-2.0.3-dist \
  /nix/store/7hiqzzfipq1rn9jpkmi8lhr0jv7afiy8-python3.13-fava-dashboards-2.0.3 \
  /nix/store/yfn7xcz5jx9hxcklhxb9ld0ba7gafk5p-python3.13-fava-dashboards-2.0.3-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sfj3i7x0sfr58dn03skkb5419xb3x965-python3.13-fava-dashboards-2.0.3 \
  /nix/store/8xw9s2niwd0xbg1v3d7h8snr7qfjnlf1-python3.14-fava-dashboards-2.0.3 \
  /nix/store/6qdvqwx1w2vzgs50ckq1p24walwwblz6-python3.14-fava-dashboards-2.0.3-dist \
  /nix/store/3w9pkpq3fp1gxdipdz8ykrm74iiirk5s-python3.13-fava-dashboards-2.0.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b3wx99a5jyrr0gk3q70dnkrwb801a6yc-python3.13-fava-dashboards-2.0.3 \
  /nix/store/kvr7wg2gihhybqamg8sg5da8hy5yhxzp-python3.13-fava-dashboards-2.0.3-dist \
  /nix/store/5cia7k5b2v6pvmlw3gyxy41za94n29c4-python3.14-fava-dashboards-2.0.3 \
  /nix/store/yq6snnb1i2yz3c8wpdm1q09pkc0ff9d8-python3.14-fava-dashboards-2.0.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.fava-dashboards
- python313Packages.fava-dashboards

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.fava-dashboards
- python313Packages.fava-dashboards

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.fava-dashboards
- python314Packages.fava-dashboards
