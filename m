From: "PandapipBot" <PandapipBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-cosmic: migrate from make to just
Date: Tue, 07 Jul 2026 14:30:30 +0000
Message-ID: <539268.c4904929480@nixpkgs.nixlore.dev>
In-Reply-To: <539268@nixpkgs.nixlore.dev>
References: <539268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539268#issuecomment-4904929480
X-GitHub-Login: PandapipBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 539268`
Commit: [`60106dc1c297156b296ec8fef854f511e15f319c`](https://github.com/NixOS/nixpkgs/commit/60106dc1c297156b296ec8fef854f511e15f319c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/60106dc1c297156b296ec8fef854f511e15f319c..pull/539268/head))
Merge: [`daedebeb31b91a4653f2518cac8aaa89b8f27423`](https://github.com/NixOS/nixpkgs/commit/daedebeb31b91a4653f2518cac8aaa89b8f27423)

Logs: https://github.com/PandapipBot/nixpkgs-review-gha/actions/runs/28869841238/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/ccdf4p7dvhl6aqarjm1jssifm8qq8601-xdg-desktop-portal-cosmic-1.2.0-debug \
  /nix/store/cfa2n62bvdljfjvdv76yj73bnwsh6a8q-xdg-desktop-portal-cosmic-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/sxaj88jw2k8vd02468xykvzjg1ipmpig-xdg-desktop-portal-cosmic-1.2.0 \
  /nix/store/idn45sinz3rabv5vjw3q73df4z9pcfgn-xdg-desktop-portal-cosmic-1.2.0-debug
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xdg-desktop-portal-cosmic

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xdg-desktop-portal-cosmic
