From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tink-tinkey: init at 1.14.1
Date: Sat, 19 Sep 2026 10:35:08 +0000
Message-ID: <502320.c5741088548@nixpkgs.nixlore.dev>
In-Reply-To: <502320@nixpkgs.nixlore.dev>
References: <502320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502320#issuecomment-5741088548
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 502320`
Commit: [`512dd821532c1f65e3f2b3c225693bffd5f80559`](https://github.com/NixOS/nixpkgs/commit/512dd821532c1f65e3f2b3c225693bffd5f80559) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/512dd821532c1f65e3f2b3c225693bffd5f80559..pull/502320/head))
Merge: [`a8b3e1857cf27712593a4d012faa2da3cddbca4c`](https://github.com/NixOS/nixpkgs/commit/a8b3e1857cf27712593a4d012faa2da3cddbca4c)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/35437558177/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/bj5a0f3wf2mm02hvkcnjjw8adaw2mw2k-tink-tinkey-1.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/547507mg4yi4mcz6y1b7lw8zg9bpxhfi-tink-tinkey-1.14.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- tink-tinkey

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- tink-tinkey

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
