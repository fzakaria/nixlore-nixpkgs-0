From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-extensions.ghidraninja-ghidra-scripts: add useSwift overridable boolean
Date: Tue, 23 Dec 2025 17:43:34 +0000
Message-ID: <461604.c3687460425@nixpkgs.nixlore.dev>
In-Reply-To: <461604@nixpkgs.nixlore.dev>
References: <461604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461604#issuecomment-3687460425
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461604`
Commit: [`a4314b2079971be847764f4103dc237bce9d5151`](https://github.com/NixOS/nixpkgs/commit/a4314b2079971be847764f4103dc237bce9d5151) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a4314b2079971be847764f4103dc237bce9d5151..pull/461604/head))
Merge: [`4ac9adf24df4e2c52db8a65b5a5ed5b1d974e48d`](https://github.com/NixOS/nixpkgs/commit/4ac9adf24df4e2c52db8a65b5a5ed5b1d974e48d)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20467534247

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461604-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/f16qvmj5n5mx4n32vsyczbc5lqq4a710-ghidraninja-ghidra-scripts-unstable-2020-10-07
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461604-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lk0la30ln08bf46mi9bny54msz5x2pm4-ghidraninja-ghidra-scripts-unstable-2020-10-07
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461604-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q4fpmjaw7jb8mq0cmjw1grznhsp66kvq-ghidraninja-ghidra-scripts-unstable-2020-10-07
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461604-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/m35b4yajl8vgjkbgkhwydpwf6igsgvmc-ghidraninja-ghidra-scripts-unstable-2020-10-07
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ghidra-extensions.ghidraninja-ghidra-scripts

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ghidra-extensions.ghidraninja-ghidra-scripts

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ghidra-extensions.ghidraninja-ghidra-scripts

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ghidra-extensions.ghidraninja-ghidra-scripts
