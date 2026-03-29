From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.idasen-ha: 2.6.4 -> 2.6.5
Date: Sun, 29 Mar 2026 02:49:09 +0000
Message-ID: <504184.c4149287901@nixpkgs.nixlore.dev>
In-Reply-To: <504184@nixpkgs.nixlore.dev>
References: <504184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504184#issuecomment-4149287901
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504184`
Commit: [`5a7ed5ce4b84c802bb0bceb0f17e97c7464b2162`](https://github.com/NixOS/nixpkgs/commit/5a7ed5ce4b84c802bb0bceb0f17e97c7464b2162) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a7ed5ce4b84c802bb0bceb0f17e97c7464b2162..pull/504184/head))
Merge: [`3f4852ce1b3b23c9b92c293fdb815d38405774e3`](https://github.com/NixOS/nixpkgs/commit/3f4852ce1b3b23c9b92c293fdb815d38405774e3)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23699477189

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504184-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/c2j1xyswfbjdy8y8cq29wd5iisymbyh0-python3.13-idasen-ha-2.6.5 \
  /nix/store/1l2n15qh1srpwqdblrrv1r1dygxc5pk9-python3.13-idasen-ha-2.6.5-dist \
  /nix/store/iw5ik575hmshv4wdfa4dfg0f3syjd9nf-python3.14-idasen-ha-2.6.5 \
  /nix/store/l5fprzszsn1h39bpkk4ya8363jq9ibwj-python3.14-idasen-ha-2.6.5-dist \
  /nix/store/v4kxrzk3jg5jxhnz9flnh3b1fgfrf1xz-homeassistant-test-idasen_desk-2026.3.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504184-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4m4pc5l9sd2krz8s4zxbxqpm6a5qkam3-python3.13-idasen-ha-2.6.5 \
  /nix/store/sqjh47r8ng73jf3m49jlw5d49k4946yb-python3.13-idasen-ha-2.6.5-dist \
  /nix/store/qkz3ckj3hx4scwxal88iv3kynv8iadz3-python3.14-idasen-ha-2.6.5 \
  /nix/store/0rlk6798v60av2y5n9pyk8l5g6kygj34-python3.14-idasen-ha-2.6.5-dist \
  /nix/store/9mhd4lhbf11wv1n70f391vfyy7frfaqa-homeassistant-test-idasen_desk-2026.3.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504184-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/66rgccj8qh1w5ivmgwf21ddyvjr85dp0-python3.13-idasen-ha-2.6.5 \
  /nix/store/vdf3dzl8vqw3s3hy89mrmkjbd9c2s4id-python3.13-idasen-ha-2.6.5-dist \
  /nix/store/b03zsnx5b28jxclrkfvhy8ql61kknava-python3.14-idasen-ha-2.6.5 \
  /nix/store/48hcxnq3w1i3c31yy7cygxary83f0vb8-python3.14-idasen-ha-2.6.5-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.idasen-ha
- python313Packages.idasen-ha.dist
- python314Packages.idasen-ha
- python314Packages.idasen-ha.dist
- tests.home-assistant-component-tests.idasen_desk

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.idasen-ha
- python313Packages.idasen-ha.dist
- python314Packages.idasen-ha
- python314Packages.idasen-ha.dist
- tests.home-assistant-component-tests.idasen_desk

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.idasen-ha
- python313Packages.idasen-ha.dist
- python314Packages.idasen-ha
- python314Packages.idasen-ha.dist
