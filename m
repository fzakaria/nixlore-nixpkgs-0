From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 19.5.2 -> 19.5.3
Date: Sat, 14 Nov 2026 09:57:01 +0000
Message-ID: <585309.c6875551029@nixpkgs.nixlore.dev>
In-Reply-To: <585309@nixpkgs.nixlore.dev>
References: <585309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585309#issuecomment-6875551029
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 585309`
Commit: [`e5a62d819d7d10419f042759f1885cc29268758a`](https://github.com/NixOS/nixpkgs/commit/e5a62d819d7d10419f042759f1885cc29268758a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e5a62d819d7d10419f042759f1885cc29268758a..pull/585309/head))
Merge: [`0265339d43ce1197f83974c9d54e77fbf8ecae2d`](https://github.com/NixOS/nixpkgs/commit/0265339d43ce1197f83974c9d54e77fbf8ecae2d)

Triggered by @gabyx (647437)
Logs: https://github.com/gabyx/nixpkgs-review-gha/actions/runs/43581457462/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gabyx-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gabyx-nixpkgs-review-gha.cachix.org-1:WmO023mKYUX1kbPU+7usdmSQ5T8wGdTePPJHkcmlYws=
  ' \
  /nix/store/sjn8fylp5clrw29z29s0y418qj40krgh-gitlab-runner-19.5.3
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- gitlab-runner

---
### `aarch64-linux`
:x: 1 package failed to build:

- gitlab-runner

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- gitlab-runner
