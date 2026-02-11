From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atac: install shell completions & manual page
Date: Wed, 11 Feb 2026 21:45:36 +0000
Message-ID: <488908.c3887394564@nixpkgs.nixlore.dev>
In-Reply-To: <488908@nixpkgs.nixlore.dev>
References: <488908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488908#issuecomment-3887394564
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488908`
Commit: [`e3cea9cb48adeba546565933b3ef9cfa6a4e9b77`](https://github.com/NixOS/nixpkgs/commit/e3cea9cb48adeba546565933b3ef9cfa6a4e9b77) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e3cea9cb48adeba546565933b3ef9cfa6a4e9b77..pull/488908/head))
Merge: [`8e4115cec54fe668093cdc28c0abcca89378250b`](https://github.com/NixOS/nixpkgs/commit/8e4115cec54fe668093cdc28c0abcca89378250b)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21923457031

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488908-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/c959dfj00x7vj8la5h67mmf3pbm898kj-atac-0.23.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488908-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qv797jwwr7251k63ryzyjqdcwiy23ssa-atac-0.23.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-488908-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qk6m536wzj4fknh3dg9iy1fhh722m8g7-atac-0.23.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-488908-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0c6xb9nn96p4ql94a9x9zc14xfr7bn7h-atac-0.23.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- atac

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- atac

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- atac

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- atac
