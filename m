From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsedmarc: 11.0.2 -> 11.0.4
Date: Thu, 22 Oct 2026 08:32:12 +0000
Message-ID: <568292.c6336385355@nixpkgs.nixlore.dev>
In-Reply-To: <568292@nixpkgs.nixlore.dev>
References: <568292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568292#issuecomment-6336385355
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 568292`
Commit: [`e4e8142b0c33481a3f2dc53c069a0287449659af`](https://github.com/NixOS/nixpkgs/commit/e4e8142b0c33481a3f2dc53c069a0287449659af) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e4e8142b0c33481a3f2dc53c069a0287449659af..pull/568292/head))
Merge: [`9b325b95f5e3945ba1c5ef201b67755394c19153`](https://github.com/NixOS/nixpkgs/commit/9b325b95f5e3945ba1c5ef201b67755394c19153)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39746326516/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n8kwsfjv9x0gyw5bwgp7aj32rdh1g0vp-python3.14-parsedmarc-11.0.4 \
  /nix/store/pq4k1z411y4yv7pjk3qzws3qqix4y7wb-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/qjq9wfxf6nqdjzdscjwxw0s9prsf7nxf-python3.14-parsedmarc-11.0.4 \
  /nix/store/wxj4ha2cz0vkslyxpg53hwmy8m75fr5i-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/mc17ydb0k42h7lhzm34h79lzjkbhc7wv-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/ly2rzvjg6k6r8k2fpmdlvybhcsk74r00-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/ylxx5b6rbkl6hjk5dndn0d73in2y02x5-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/d3j6yrza1796bjn0m3gx76645qdnhm9n-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/kg24aqyzvyd5ywky9gxjpzma2fw93916-python3.13-parsedmarc-11.0.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ywm1gy0pvpwdizzx0bxpq0qkg58db6b2-python3.13-parsedmarc-11.0.4 \
  /nix/store/d42npxgsry5dxmgkbypkbkr0r3lvfvmk-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/n5w1iysvajavav2cj8av9h80yh1s2y9b-python3.14-parsedmarc-11.0.4 \
  /nix/store/qz6c7ws8nh6lxb8jzskviwhissx21b5j-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/ihxr86hc6rsrlsfz0384j4j59w2d803y-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/w67wvg5lsp73n6ga1kgbwig53cgq0dwc-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/954sab1ca6amqw7gx4xvckzcy475jhf9-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/n30cliy2mzy81acpjdp9yspablkcykpz-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/qxxg7b8y4vila1dja3gxvxgizs2s34q1-python3.14-parsedmarc-11.0.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nacaadsv6017zr0pjrylzqv84zm47mm7-python3.14-parsedmarc-11.0.4 \
  /nix/store/n4nqzdzn7vqxkngy12babfwlgwxgb6i8-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/c1cc193qdahhhg5ki636g3xj6gix9d9m-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/q6azdyc25ssnrn4syc4amgj3k0pwhx8h-python3.14-parsedmarc-11.0.4 \
  /nix/store/n4829cb0iy0nzv35d0bl2bmwqcl9qahv-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/r40wsnax0k6h2knpip5cynh9wxn58n7p-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/483c0srxg5q20lcnblgmdx0ibc5g0q0k-python3.13-parsedmarc-11.0.4 \
  /nix/store/0qafq1nmg66znaxf2fjii9czs5lx05s5-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/zdzyxsyzg2yicixns9x9knzklqvf69zm-python3.14-parsedmarc-11.0.4-dashboard
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.parsedmarc
- parsedmarc
- python314Packages.parsedmarc

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- parsedmarc
- python313Packages.parsedmarc
- python314Packages.parsedmarc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- parsedmarc
- python313Packages.parsedmarc
- python314Packages.parsedmarc
