From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysigma-backend-elasticsearch: 2.1.0 -> 2.1.1
Date: Fri, 23 Oct 2026 12:27:17 +0000
Message-ID: <551742.c6364856928@nixpkgs.nixlore.dev>
In-Reply-To: <551742@nixpkgs.nixlore.dev>
References: <551742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551742#issuecomment-6364856928
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 551742`
Commit: [`16dfed764e01e791c5af944456ec17ed134cfeda`](https://github.com/NixOS/nixpkgs/commit/16dfed764e01e791c5af944456ec17ed134cfeda) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/16dfed764e01e791c5af944456ec17ed134cfeda..pull/551742/head))
Merge: [`74019644a83a0ebdf5702892c1a9cbab8b66c872`](https://github.com/NixOS/nixpkgs/commit/74019644a83a0ebdf5702892c1a9cbab8b66c872)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39952857203/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sssr3v8ha89l764s7q2rjk4yxnrw028p-python3.13-pysigma-backend-opensearch-2.0.3 \
  /nix/store/l5076gx1m88b02plkw3wqy7nbf5vbmxn-python3.13-pysigma-backend-opensearch-2.0.3-dist \
  /nix/store/gff83sgjvp95f3cxidb7gh06fh09hw3k-sigma-cli-3.1.0-dist \
  /nix/store/svf1n5k22821dj6hipwwphzmzy1w7w7g-sigma-cli-3.1.0 \
  /nix/store/hw24h69pnklcpjgppf3x36ddgjfrkq4x-python3.13-pysigma-backend-elasticsearch-2.1.1-dist \
  /nix/store/wxsp8h67f3gzwac4c0448yki1slvbf10-python3.14-pysigma-backend-elasticsearch-2.1.1-dist \
  /nix/store/7f1x2w661ha6ls052qkdg6ks12bgngjm-python3.14-pysigma-backend-elasticsearch-2.1.1 \
  /nix/store/7fdian1wzbiycm4mcrxay1s1npgba9yv-python3.14-pysigma-backend-opensearch-2.0.3-dist \
  /nix/store/kg7770q3b0y7hdpss7y860vbg7lj946l-python3.13-pysigma-backend-elasticsearch-2.1.1 \
  /nix/store/7dxi7hd0kg0n3p5109a10hj0rvvpxkg7-python3.14-pysigma-backend-opensearch-2.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/03yvmsxhxlj6n9rnzglk7ijf20fni58z-sigma-cli-3.1.0-dist \
  /nix/store/wp7mk0ajj81kl74xhw15fnl2g62sdzsv-sigma-cli-3.1.0 \
  /nix/store/1nyc6910fxaj95r1bfndjl51qndj7jq0-python3.14-pysigma-backend-elasticsearch-2.1.1-dist \
  /nix/store/lsn7wr5sbps65idm5p2g9y5xk6i08fga-python3.13-pysigma-backend-elasticsearch-2.1.1-dist \
  /nix/store/57753yp0cfbvjgil1fb03zdx9rw6rjyi-python3.14-pysigma-backend-opensearch-2.0.3 \
  /nix/store/gy2g7nbbqnx25cch2klv7nhxn2599byy-python3.14-pysigma-backend-elasticsearch-2.1.1 \
  /nix/store/985lgj3wrw9h8wg3rzmi2ad9fmf1qiw2-python3.13-pysigma-backend-elasticsearch-2.1.1 \
  /nix/store/4x5l7ksqnm1j48cg8b4ri8ykwdahiws0-python3.13-pysigma-backend-opensearch-2.0.3 \
  /nix/store/2vmyhrsg57mg0k1n7f5br6fwpyn5ah28-python3.14-pysigma-backend-opensearch-2.0.3-dist \
  /nix/store/iq956xzkjdj1jppmhqxsk023w7s156ic-python3.13-pysigma-backend-opensearch-2.0.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h8lkiwf4cp104hfdy74bxj5610rbxavi-python3.13-pysigma-backend-elasticsearch-2.1.1-dist \
  /nix/store/dambc7sv79fy1a5hq88rz8rq86d6nf42-sigma-cli-3.1.0-dist \
  /nix/store/g8xn16l0hjlv7xpkrlzapmm3n1wk5049-python3.13-pysigma-backend-elasticsearch-2.1.1 \
  /nix/store/dyq4ys03k1mlq7vfqrwga1qi42niklpk-python3.14-pysigma-backend-opensearch-2.0.3 \
  /nix/store/5zdxvd947lfsvnnp61qxqrflxb2x4pb7-python3.13-pysigma-backend-opensearch-2.0.3 \
  /nix/store/wyicfrbikn14zyagvvwhphb0416v0ik6-python3.14-pysigma-backend-elasticsearch-2.1.1-dist \
  /nix/store/9j4kr7gy1n98lpjb45g2zsrfcpz40xm4-python3.14-pysigma-backend-opensearch-2.0.3-dist \
  /nix/store/qrprjvrikyfpfwp11rd52hbl9p9xfvpj-python3.14-pysigma-backend-elasticsearch-2.1.1 \
  /nix/store/fh8g8rsszzfx8sar8n5hqizkabzzmjjq-sigma-cli-3.1.0 \
  /nix/store/jgrppdzd1mkrqbpa7d94gqvqnwd27dhq-python3.13-pysigma-backend-opensearch-2.0.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python314Packages.pysigma-backend-elasticsearch
- python314Packages.pysigma-backend-opensearch
- sigma-cli
- python313Packages.pysigma-backend-elasticsearch
- python313Packages.pysigma-backend-opensearch

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python314Packages.pysigma-backend-elasticsearch
- python314Packages.pysigma-backend-opensearch
- sigma-cli
- python313Packages.pysigma-backend-elasticsearch
- python313Packages.pysigma-backend-opensearch

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- python313Packages.pysigma-backend-elasticsearch
- python313Packages.pysigma-backend-opensearch
- python314Packages.pysigma-backend-elasticsearch
- python314Packages.pysigma-backend-opensearch
- sigma-cli
