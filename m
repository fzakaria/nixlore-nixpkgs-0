From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runpodctl: modernize
Date: Sat, 07 Nov 2026 03:01:39 +0000
Message-ID: <584155.c6701374720@nixpkgs.nixlore.dev>
In-Reply-To: <584155@nixpkgs.nixlore.dev>
References: <584155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584155#issuecomment-6701374720
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 584155`
Commit: [`dc215f3379a2be0075f45e2428833c5c81b80789`](https://github.com/NixOS/nixpkgs/commit/dc215f3379a2be0075f45e2428833c5c81b80789) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc215f3379a2be0075f45e2428833c5c81b80789..pull/584155/head))
Merge: [`c7dc513f1b18c9342a279f176d3c2f337c1d7146`](https://github.com/NixOS/nixpkgs/commit/c7dc513f1b18c9342a279f176d3c2f337c1d7146)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/42331149383/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/6zn7i8z5qcn6a40y8pbv1z0y4bnwaz4a-runpodctl-3.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/v9s1rxasw4mr1iv87yym3n3k96ya6z82-runpodctl-3.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/ilngcprh6m6q3k6bhq4jrjhpkbfmsrjr-runpodctl-3.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- runpodctl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- runpodctl

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- runpodctl
