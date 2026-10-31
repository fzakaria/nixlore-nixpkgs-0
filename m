From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chuckya: 0-unstable-2026-10-10 -> 0-unstable-2026-10-29
Date: Sat, 31 Oct 2026 15:38:07 +0000
Message-ID: <581437.c6545504839@nixpkgs.nixlore.dev>
In-Reply-To: <581437@nixpkgs.nixlore.dev>
References: <581437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581437#issuecomment-6545504839
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6212f83`](https://github.com/Defelo/nixpkgs-review-gha/commit/6212f835e1fb85f049f2002315356c5bc33fc756))

Command: `nixpkgs-review pr 581437 --tests`
Commit: [`a1208e431c58917dd1660b84b1a67a844937f0f3`](https://github.com/NixOS/nixpkgs/commit/a1208e431c58917dd1660b84b1a67a844937f0f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a1208e431c58917dd1660b84b1a67a844937f0f3..pull/581437/head))
Merge: [`441eaf36ec0f6c9900c750d9c6cc63aaa3cf11d5`](https://github.com/NixOS/nixpkgs/commit/441eaf36ec0f6c9900c750d9c6cc63aaa3cf11d5)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/41214970219/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g95gilq1qpcdc7b82wry8w45cypxb5il-chuckya-0-unstable-2026-10-29
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0w89ycxpw27hj212dx8p5iskwpl4gyxn-chuckya-0-unstable-2026-10-29
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- chuckya

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- chuckya

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
