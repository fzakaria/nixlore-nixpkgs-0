From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avm: init at 1.0.0
Date: Tue, 20 Oct 2026 18:03:32 +0000
Message-ID: <526548.c6297674144@nixpkgs.nixlore.dev>
In-Reply-To: <526548@nixpkgs.nixlore.dev>
References: <526548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526548#issuecomment-6297674144
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 526548`
Commit: [`aaad7f797d955d1f980b1c60ea3f391341000e2e`](https://github.com/NixOS/nixpkgs/commit/aaad7f797d955d1f980b1c60ea3f391341000e2e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aaad7f797d955d1f980b1c60ea3f391341000e2e..pull/526548/head))
Merge: [`e76fc333c19db76cc10978f0802f2277cebdd1b3`](https://github.com/NixOS/nixpkgs/commit/e76fc333c19db76cc10978f0802f2277cebdd1b3)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/39464963439/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/ddbc2bf8yvq8a0ab40dbnv5fkjb9vqig-avm-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/rajx7mwdrxy37xych1pqm96vnnvw2rfl-avm-1.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/vkyya6k9xiyg493x7z6d1dalcx0qnj7f-avm-1.0.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- avm

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- avm

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- avm
