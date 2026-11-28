From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deltalake: 1.6.6 -> 1.7.0
Date: Sat, 28 Nov 2026 01:15:51 +0000
Message-ID: <594079.c7231540615@nixpkgs.nixlore.dev>
In-Reply-To: <594079@nixpkgs.nixlore.dev>
References: <594079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594079#issuecomment-7231540615
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594079`
Commit: [`484ec87a16060340413d32ec4596331e542b29f8`](https://github.com/NixOS/nixpkgs/commit/484ec87a16060340413d32ec4596331e542b29f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/484ec87a16060340413d32ec4596331e542b29f8..pull/594079/head))
Merge: [`cff3e4f2e5576f5b5f80eb1d620427655abf17e9`](https://github.com/NixOS/nixpkgs/commit/cff3e4f2e5576f5b5f80eb1d620427655abf17e9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46080890343/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ysbfvjh7x9699hwgwdsgpjk9hkiccqgf-python3.13-daft-0.7.26 \
  /nix/store/p0ncm5nb3p76z77h0lfw8jmsj6ivkp47-python3.13-deltalake-1.7.0-dist \
  /nix/store/qvcdr90si04xxfmc6svd6h9gmdr100jp-python3.14-daft-0.7.26 \
  /nix/store/l9zglskjxdhj9dy3sfng5i9psilz3dxr-python3.13-daft-0.7.26-dist \
  /nix/store/0l7k333b0r7mah4lxqiywac9iz04p0wz-python3.14-deltalake-1.7.0 \
  /nix/store/agy9rh69z4qdj7bzqzfd0h88j3yc8svl-python3.14-daft-0.7.26-dist \
  /nix/store/anr2414bncf0qrg2503hk8d7hmydg0jh-python3.14-deltalake-1.7.0-dist \
  /nix/store/wc5qdlc0f793c7i0wqjbh95kn7i1j30w-python3.13-deltalake-1.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yrizjlnngxw1b1kkd0k2rxqsj1paib2w-python3.14-daft-0.7.26 \
  /nix/store/b5ppr95g9if18q6mvvwxlry6irg1zw1m-python3.13-deltalake-1.7.0-dist \
  /nix/store/m6i981dhwfnn36lb3wflc8kifi1rqkny-python3.13-deltalake-1.7.0 \
  /nix/store/zsx2igx1lp53qlhb1qpv3ml9r45h68mk-python3.14-daft-0.7.26-dist \
  /nix/store/daazsf3myc26vwbws3c5r5257qg8qq99-python3.13-daft-0.7.26-dist \
  /nix/store/havy8wz1fdn9frgiz2rq14c64k8yd5rm-python3.14-deltalake-1.7.0 \
  /nix/store/zybvq9y1mmxj2g28i0s387lp22689138-python3.14-deltalake-1.7.0-dist \
  /nix/store/gbx76v7f161hiikd1na48fz8wig88lxq-python3.13-daft-0.7.26
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.deltalake
- python314Packages.deltalake
- python314Packages.daft
- python313Packages.daft

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.deltalake
- python314Packages.deltalake
- python313Packages.daft
- python314Packages.daft

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python313Packages.daft
- python313Packages.deltalake
- python314Packages.daft
- python314Packages.deltalake
