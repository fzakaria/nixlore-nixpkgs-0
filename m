From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Fri, 23 Oct 2026 09:26:48 +0000
Message-ID: <567242.c6361782871@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-6361782871
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 567242 --additional-package nixosTests.paperclip`
Commit: [`c56243d0549f4a36b3edf72b6b0330c6d7844467`](https://github.com/NixOS/nixpkgs/commit/c56243d0549f4a36b3edf72b6b0330c6d7844467) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c56243d0549f4a36b3edf72b6b0330c6d7844467..pull/567242/head))
Merge: [`035555a9c872b2a72832457c6cd989f34cbadbee`](https://github.com/NixOS/nixpkgs/commit/035555a9c872b2a72832457c6cd989f34cbadbee)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/39926271036

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-567242-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/01b69b492rac65z0i41c15wy38n3n2cv-vm-test-run-paperclip \
  /nix/store/lrjjv1avrp8gaimpdzq10ixajqhrdi6n-paperclip-0.3.1-unstable-2026-10-23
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
