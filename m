From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: fix build by preserving original filename
Date: Sat, 21 Mar 2026 02:46:14 +0000
Message-ID: <501183.c4101920401@nixpkgs.nixlore.dev>
In-Reply-To: <501183@nixpkgs.nixlore.dev>
References: <501183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501183#issuecomment-4101920401
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501183`
Commit: [`065a08ad12ff6c78d4b67543903d545da3977131`](https://github.com/NixOS/nixpkgs/commit/065a08ad12ff6c78d4b67543903d545da3977131) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/065a08ad12ff6c78d4b67543903d545da3977131..pull/501183/head))
Merge: [`e2409a67249a615ee3259ac125fa758b95abb32f`](https://github.com/NixOS/nixpkgs/commit/e2409a67249a615ee3259ac125fa758b95abb32f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23370296855

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501183-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4xjx0wpaskd0xa8kvkj0rg1qi92na20x-github-copilot-cli-1.0.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501183-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qpjj41zn2xz2sa9img7nm5bzq06c9q5b-github-copilot-cli-1.0.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501183-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qkpfcpl0mwv0c1kszy95szh1cbg98dbb-github-copilot-cli-1.0.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501183-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5p2lbzi7gx75ccld56rzcmi2mrrppnqb-github-copilot-cli-1.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- github-copilot-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- github-copilot-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- github-copilot-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- github-copilot-cli
