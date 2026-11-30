From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nexusrpc: 1.5.0 -> 1.6.0
Date: Mon, 30 Nov 2026 05:20:50 +0000
Message-ID: <595337.c7269581333@nixpkgs.nixlore.dev>
In-Reply-To: <595337@nixpkgs.nixlore.dev>
References: <595337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595337#issuecomment-7269581333
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595337`
Commit: [`1a19f5c666d36f3b219ec0293640c866b219810f`](https://github.com/NixOS/nixpkgs/commit/1a19f5c666d36f3b219ec0293640c866b219810f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a19f5c666d36f3b219ec0293640c866b219810f..pull/595337/head))
Merge: [`6349454a85f3b1ea214c1d4c53ddf1ba27b01f03`](https://github.com/NixOS/nixpkgs/commit/6349454a85f3b1ea214c1d4c53ddf1ba27b01f03)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46353379173/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nj52rhxafs12va3rwch30dfwnkg1zjd7-python3.14-nexus-rpc-1.6.0-dist \
  /nix/store/jcwkl3g886md2fw4gr7cvcjibb9sij5d-python3.13-nexus-rpc-1.6.0-dist \
  /nix/store/47kf8r9sqxc3lpwa4jrsaz36b72gjgi9-python3.13-nexus-rpc-1.6.0 \
  /nix/store/ggpy8wggka7lwyn2ndhcy74c1w7zikbs-python3.14-nexus-rpc-1.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zp4y1rg0zjr830n9qvr3zcp42fpjgjb9-python3.14-nexus-rpc-1.6.0 \
  /nix/store/kwy1qg87zyhh5qxwr2zk4cgq3a0g75dp-python3.13-nexus-rpc-1.6.0-dist \
  /nix/store/zzzbjzqz0cd4d7s66zamqi35lw8hlag9-python3.13-nexus-rpc-1.6.0 \
  /nix/store/5gi5b7m26ci1dw6bh5pvwmwf6qrpp7bj-python3.14-nexus-rpc-1.6.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/60z1wfj0mzpiczb0n84pcj0kid5lr947-python3.14-nexus-rpc-1.6.0 \
  /nix/store/5f9jbzk2pz3957rqc9f8gx88jaywzaaw-python3.13-nexus-rpc-1.6.0 \
  /nix/store/z2v9az2gfhrk66xyfizi34yh6c795vg9-python3.13-nexus-rpc-1.6.0-dist \
  /nix/store/7prvgcnrlymg6zngm4wffgcs0ccjc3nh-python3.14-nexus-rpc-1.6.0-dist
```
---
### `x86_64-linux`

  :x: 5 packages failed to build:

- python313Packages.temporalio
- python314Packages.openai-agents
- python314Packages.temporalio
- agentic-radar
- python313Packages.openai-agents

  :white_check_mark: 2 packages built:

- python313Packages.nexusrpc
- python314Packages.nexusrpc

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- python313Packages.temporalio
- python314Packages.openai-agents
- python314Packages.temporalio
- agentic-radar
- python313Packages.openai-agents

  :white_check_mark: 2 packages built:

- python313Packages.nexusrpc
- python314Packages.nexusrpc

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- agentic-radar
- python313Packages.openai-agents
- python313Packages.temporalio
- python314Packages.openai-agents
- python314Packages.temporalio

  :white_check_mark: 2 packages built:

- python313Packages.nexusrpc
- python314Packages.nexusrpc
