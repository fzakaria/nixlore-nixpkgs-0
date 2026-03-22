From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: use Go 1.26
Date: Sun, 22 Mar 2026 09:15:38 +0000
Message-ID: <502142.c4105867663@nixpkgs.nixlore.dev>
In-Reply-To: <502142@nixpkgs.nixlore.dev>
References: <502142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502142#issuecomment-4105867663
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502142`
Commit: [`9955a9fef281957b723b4320a574ec286f89874c`](https://github.com/NixOS/nixpkgs/commit/9955a9fef281957b723b4320a574ec286f89874c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9955a9fef281957b723b4320a574ec286f89874c..pull/502142/head))
Merge: [`9634f601377f7d0cbfe5a40f7c1cea9e6c5e81f9`](https://github.com/NixOS/nixpkgs/commit/9634f601377f7d0cbfe5a40f7c1cea9e6c5e81f9)

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/23399798851

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502142-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/nyijib6swbd9a6644g7ccaxbd51nq4ib-caddy-2.11.2 \
  /nix/store/858hsdg09rcgq2n00ri64kqmcbx842mv-styx-0.7.5 \
  /nix/store/2lapj9adfakkzmf9q5mkqcm69pqnq63r-styx-0.7.5-lib \
  /nix/store/7v6fi4q0m17f8vv22dqpxj6qfh8nsagr-styx-0.7.5-themes
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502142-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/lmrsawx5fp4y98xqx0blaasn6pjz3w6m-caddy-2.11.2 \
  /nix/store/nf5xn1bzmx0awb8k5jydi3wyhqrnwd92-styx-0.7.5 \
  /nix/store/srv5byy2cl3yrm3nhvjh8bl5bml8f0wp-styx-0.7.5-lib \
  /nix/store/jx8wj7izv3wf4bm3p5vqb8gl8ynrjskl-styx-0.7.5-themes
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502142-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/6i9p8ildsnsdww9jr78n1hikcc8kq20n-caddy-2.11.2 \
  /nix/store/yx5mzlpcwxsvf4a4q1rc45krf232alrd-styx-0.7.5 \
  /nix/store/pl3lp1h87axpbwi8s17xingc0m9cr08c-styx-0.7.5-lib \
  /nix/store/s6x84cbrk9jni0mj8d9xd62xsl5xa1rd-styx-0.7.5-themes
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- caddy
- styx
- styx.lib
- styx.themes

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- caddy
- styx
- styx.lib
- styx.themes

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- caddy
- styx
- styx.lib
- styx.themes
