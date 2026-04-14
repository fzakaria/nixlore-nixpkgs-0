From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] xfr: init at 0.9.6
Date: Tue, 14 Apr 2026 07:10:00 +0000
Message-ID: <509829.c4241918632@nixpkgs.nixlore.dev>
In-Reply-To: <509829@nixpkgs.nixlore.dev>
References: <509829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509829#issuecomment-4241918632
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509829`
Commit: [`b1011a9fbf353f83c81510b0d7bc5bd66baf0759`](https://github.com/NixOS/nixpkgs/commit/b1011a9fbf353f83c81510b0d7bc5bd66baf0759) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b1011a9fbf353f83c81510b0d7bc5bd66baf0759..pull/509829/head))
Merge: [`0ae1cf015df5227db2343963984cabd15d857016`](https://github.com/NixOS/nixpkgs/commit/0ae1cf015df5227db2343963984cabd15d857016)

Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/24385513673

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509829-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tom-public:Ud9mMj36/fwUFnytS6klkXzaZKDDVpRU/2Vzx/fo3nE=
  ' \
  /nix/store/yk0bciyb60i7ckfv1qwqpclc0c8wphi8-xfr-0.9.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509829-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tom-public:Ud9mMj36/fwUFnytS6klkXzaZKDDVpRU/2Vzx/fo3nE=
  ' \
  /nix/store/q3cxzdhysv0gfs38ks0l708d84bha085-xfr-0.9.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xfr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xfr
