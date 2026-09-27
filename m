From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Sun, 27 Sep 2026 01:17:18 +0000
Message-ID: <567242.c5851558525@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-5851558525
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 567242 --additional-package nixosTests.paperclip`
Commit: [`6e82ea4ba040a13964058c9d9714a54a1ad09936`](https://github.com/NixOS/nixpkgs/commit/6e82ea4ba040a13964058c9d9714a54a1ad09936) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6e82ea4ba040a13964058c9d9714a54a1ad09936..pull/567242/head))
Merge: [`47fdec6a14e9663349987044f4a18ffec9f373d8`](https://github.com/NixOS/nixpkgs/commit/47fdec6a14e9663349987044f4a18ffec9f373d8)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/36283552567

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-567242-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/cnnirnnjkgzw07mwd0gs4hw7v1cfw90f-vm-test-run-paperclip \
  /nix/store/76d3irgkbg2v99g2nk3xn70jnhj3m3z8-paperclip-0.3.1-unstable-2026-09-26
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- nixosTests.paperclip

  :white_check_mark: 1 package built:

- paperclip
