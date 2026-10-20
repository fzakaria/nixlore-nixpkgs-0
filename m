From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.proton-client: drop
Date: Tue, 20 Oct 2026 21:25:01 +0000
Message-ID: <462851.c6301816606@nixpkgs.nixlore.dev>
In-Reply-To: <462851@nixpkgs.nixlore.dev>
References: <462851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462851#issuecomment-6301816606
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 462851`
Commit: [`07527da9269f293c7804845db5cf0273e13461a1`](https://github.com/NixOS/nixpkgs/commit/07527da9269f293c7804845db5cf0273e13461a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/07527da9269f293c7804845db5cf0273e13461a1..pull/462851/head))
Merge: [`1ede153c2dccca4791773885dc17a01348b83649`](https://github.com/NixOS/nixpkgs/commit/1ede153c2dccca4791773885dc17a01348b83649)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39498085548/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/27z35h1f8s4w512f66jskx6r4d68mb4g-python3.14-proton-client-0.7.1 \
  /nix/store/qz9bafk9zj75f42apwf7qysx4fc4ac5r-python3.14-proton-client-0.7.1-dist \
  /nix/store/wn5qwz2ylsr1b7cb93xgkhxmd7lcaymh-python3.13-proton-client-0.7.1-dist \
  /nix/store/s6sn8sf10j2k8bg73mjnjvjm6lhl4lq8-python3.13-proton-client-0.7.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nb3ipwf2r1s6zw9amj882vlcgxviq46f-python3.14-proton-client-0.7.1 \
  /nix/store/jscjpsbrqianbivn0m6904mnwjqv11q5-python3.13-proton-client-0.7.1 \
  /nix/store/3pvzihp0jvwa5f28b8xsb1v6klmv7k6i-python3.14-proton-client-0.7.1-dist \
  /nix/store/k276n3f9f8mlr2nmwpkkprl445kkk74i-python3.13-proton-client-0.7.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.proton-client
- python314Packages.proton-client

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.proton-client
- python313Packages.proton-client

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
