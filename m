From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] venator: fix build; fix blank UI on NVIDIA GPU and X11
Date: Tue, 05 May 2026 00:22:31 +0000
Message-ID: <515556.c4375584430@nixpkgs.nixlore.dev>
In-Reply-To: <515556@nixpkgs.nixlore.dev>
References: <515556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515556#issuecomment-4375584430
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515556`
Commit: [`5509868187c6d66b331baaaba98facc89e894425`](https://github.com/NixOS/nixpkgs/commit/5509868187c6d66b331baaaba98facc89e894425) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5509868187c6d66b331baaaba98facc89e894425..pull/515556/head))
Merge: [`ef5797c0cc540c7a2a66136bdbad414a7d9d665b`](https://github.com/NixOS/nixpkgs/commit/ef5797c0cc540c7a2a66136bdbad414a7d9d665b)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25350313458

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515556-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xs0kkshsag76vgsm18bql46lp4j4qaz2-venator-1.0.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515556-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/h0mv5i94hqylv4dirvmfd9rqvpn1i443-venator-1.0.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515556-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/r9bjcz3fnc0drnw13q6l97z6izdlib4r-venator-1.0.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515556-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gm5p2vh411hkbs350axymik8m5n3ssv8-venator-1.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- venator

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- venator

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- venator

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- venator
