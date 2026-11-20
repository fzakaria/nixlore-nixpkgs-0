From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lib50: 3.2.2 -> 3.2.3
Date: Fri, 20 Nov 2026 22:32:40 +0000
Message-ID: <590568.c7052230186@nixpkgs.nixlore.dev>
In-Reply-To: <590568@nixpkgs.nixlore.dev>
References: <590568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590568#issuecomment-7052230186
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590568`
Commit: [`ba21a072841396c95fc5065d42760281ad769176`](https://github.com/NixOS/nixpkgs/commit/ba21a072841396c95fc5065d42760281ad769176) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba21a072841396c95fc5065d42760281ad769176..pull/590568/head))
Merge: [`035ef67e046d6de4be535612047d486368e90d3b`](https://github.com/NixOS/nixpkgs/commit/035ef67e046d6de4be535612047d486368e90d3b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44828854385/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1plbazlvlfrhi4haid0b4g93kdl2mh6k-check50-3.4.0 \
  /nix/store/1jbg6hgxpp9hmwpy35wspzwspsdfs6v0-python3.14-lib50-3.2.3-dist \
  /nix/store/6y2l96dma6b0qmg2nms4d48c4l44m1h3-python3.13-lib50-3.2.3 \
  /nix/store/5b9x4sn4wx78blakx7qmybcpzlmvnh0b-python3.14-lib50-3.2.3 \
  /nix/store/567x0i3bx4mwgiaflxx8yhnlmkc87xl1-submit50-3.2.1-dist \
  /nix/store/l4c9s376plj12c43vmgmrq7m0sdjsysa-compare50-1.2.13 \
  /nix/store/c5z1i0rzmrkh0qa41w7rklwg0sxmy6rg-python3.13-lib50-3.2.3-dist \
  /nix/store/w497c2hcwmkf42adanfjb9wksd3yqd98-compare50-1.2.13-dist \
  /nix/store/nln3b9gd48q75jj4pfy6fz231vv0zga2-check50-3.4.0-dist \
  /nix/store/8lqrw3xgmb47wab1jhyppj4wd42vvmr6-submit50-3.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ynb3gzff8kzn70ibrd1y4psxmvjalrfm-compare50-1.2.13 \
  /nix/store/psg0ymsjiah9s5xr8qmi273xsjlppjyx-python3.14-lib50-3.2.3 \
  /nix/store/ys3fj8ha5yh71vpc04x6zz90akj7rik4-check50-3.4.0-dist \
  /nix/store/923fc20ha1hyc0wwwqwxzwq4c52s5b39-submit50-3.2.1 \
  /nix/store/r4611dngf4gwfc8j4lg2rwjc0ckffbkm-check50-3.4.0 \
  /nix/store/c8znj9gp4adn0firrpj774qd70f7iak4-python3.14-lib50-3.2.3-dist \
  /nix/store/haj97qawzkm5w7l8lkcr8637a5kjmb2m-submit50-3.2.1-dist \
  /nix/store/67vf0wgzfrcgf7kny437hjm7fi54yg6k-python3.13-lib50-3.2.3 \
  /nix/store/xq6lngqhsb8k6b1xiljh4mnvdd4yszg9-compare50-1.2.13-dist \
  /nix/store/p12cppmf85a6d75vzswbpj04l9ggxxpa-python3.13-lib50-3.2.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yxjqwpxy2yhh66di01if4n6hj78yzj66-python3.14-lib50-3.2.3-dist \
  /nix/store/v9lzz390naixs4d8ahkb14zdggwk87p3-python3.14-lib50-3.2.3 \
  /nix/store/358rfxrqxdshdcadcvc5629nizgmllpd-submit50-3.2.1-dist \
  /nix/store/rjhjhmf7d22iqijxvj417q3wkz216cd5-compare50-1.2.13 \
  /nix/store/bqbr4sa23imy8dgb52093vcg4aig2jmy-check50-3.4.0-dist \
  /nix/store/424n86vb5g607c7h5kzm7j0kr853vmb1-python3.13-lib50-3.2.3-dist \
  /nix/store/k39jsvhddmr0nkd9c84yg7ckvffz9wkg-submit50-3.2.1 \
  /nix/store/m0wrfm3cwzid4p57p7x3c0pbjadxv42x-python3.13-lib50-3.2.3 \
  /nix/store/q2mj10xf3l9sw23r4c88aqs4q22a94fi-check50-3.4.0 \
  /nix/store/11sm6v9dsnj0s5bbikl6ik8m0rqz7p3h-compare50-1.2.13-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.lib50
- check50
- submit50
- python314Packages.lib50
- compare50

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.lib50
- check50
- submit50
- python314Packages.lib50
- compare50

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- check50
- compare50
- python313Packages.lib50
- python314Packages.lib50
- submit50
