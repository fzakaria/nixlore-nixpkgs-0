From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: fix darwin side to use correct substitute paths
Date: Fri, 12 Jun 2026 05:34:47 +0000
Message-ID: <530312.c4687801892@nixpkgs.nixlore.dev>
In-Reply-To: <530312@nixpkgs.nixlore.dev>
References: <530312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530312#issuecomment-4687801892
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 530312`
Commit: [`98bf6a542a3b938201b03967d077d27b02be104b`](https://github.com/NixOS/nixpkgs/commit/98bf6a542a3b938201b03967d077d27b02be104b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98bf6a542a3b938201b03967d077d27b02be104b..pull/530312/head))
Merge: [`2afb551e185c4899585ff8fb49203e31a28a7448`](https://github.com/NixOS/nixpkgs/commit/2afb551e185c4899585ff8fb49203e31a28a7448)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/27396047132/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/q3rf1r2a4imjykf15q17wmfafs85sz7y-fluvio-cli-0.18.1 \
  /nix/store/s0sgb9gmiqr4wlzd2myi1aglk2vy4ssr-airlift-0.4.0-dist \
  /nix/store/cf11farvhwx9jjhbbxdaqgpmbkrjp0kk-airlift-0.4.0 \
  /nix/store/3q2l41vpbkq2j5dckjn7bc20c3dc8l9b-chart-testing-3.14.0 \
  /nix/store/7lydi95i5w0w0yfci6aik3s4g0f5wnsv-holos-0.106.0 \
  /nix/store/3y7jjsm5k83gj9rwkb27dhsy2vampj3p-kubernetes-helm-4.2.0
```
---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- airlift
- chart-testing
- fluvio
- holos
- kubernetes-helm
