From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openinference-semantic-conventions: 0.1.32 -> 0.1.48
Date: Wed, 04 Nov 2026 09:20:49 +0000
Message-ID: <561483.c6627270460@nixpkgs.nixlore.dev>
In-Reply-To: <561483@nixpkgs.nixlore.dev>
References: <561483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561483#issuecomment-6627270460
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 561483`
Commit: [`155ac42d4160118d3b817c77285b7a067a8793fe`](https://github.com/NixOS/nixpkgs/commit/155ac42d4160118d3b817c77285b7a067a8793fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/155ac42d4160118d3b817c77285b7a067a8793fe..pull/561483/head))
Merge: [`da14a3f2d32c0fb843254f9e7cb7f2a3e0a148ef`](https://github.com/NixOS/nixpkgs/commit/da14a3f2d32c0fb843254f9e7cb7f2a3e0a148ef)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41798578762/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zr6569z41i2421v3fqla7hby6k964xwn-python3.13-openinference-semantic-conventions-0.1.43 \
  /nix/store/psbmw6w60as3f43lif3xa8c013mi83sn-python3.14-openinference-semantic-conventions-0.1.43-dist \
  /nix/store/bh84a6xrpyz47hiryfw71ai6jwdfnd29-python3.14-openinference-semantic-conventions-0.1.43 \
  /nix/store/78czhp7lchnbv1x5pzgwi45nyir2kd6p-python3.13-openinference-semantic-conventions-0.1.43-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/77x4bbllz4kfyfks68bpyi4z1c3svn3f-python3.14-openinference-semantic-conventions-0.1.43 \
  /nix/store/4yadp4qnq3x0zb3c3xcgrmmch3jw01n9-python3.14-openinference-semantic-conventions-0.1.43-dist \
  /nix/store/242zhldfgriazv8rj7ac72a2kn8b2ddl-python3.13-openinference-semantic-conventions-0.1.43-dist \
  /nix/store/sjr9gsh1rnfhnh2fn2mzqp7sgn8yni0p-python3.13-openinference-semantic-conventions-0.1.43
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kp7zq2z8jjjnnnvci6svcjbf3g99lnvq-python3.13-openinference-semantic-conventions-0.1.43 \
  /nix/store/bm9vy0dzwqb83cazam9clnj2yxl23pv1-python3.14-openinference-semantic-conventions-0.1.43 \
  /nix/store/8hy948r384hx21s2v95694frnc6r24rx-python3.14-openinference-semantic-conventions-0.1.43-dist \
  /nix/store/r9q8ck62m5f02dd23x9pvzm5z150xycw-python3.13-openinference-semantic-conventions-0.1.43-dist
```
---
### `x86_64-linux`

  :x: 7 packages failed to build:

- python313Packages.openinference-instrumentation
- python313Packages.openinference-instrumentation-claude-agent-sdk
- python313Packages.openinference-instrumentation-openai
- python314Packages.openinference-instrumentation
- python314Packages.openinference-instrumentation-openai
- python314Packages.openinference-instrumentation-claude-agent-sdk
- cai

  :white_check_mark: 2 packages built:

- python313Packages.openinference-semantic-conventions
- python314Packages.openinference-semantic-conventions

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- python313Packages.openinference-instrumentation
- python313Packages.openinference-instrumentation-claude-agent-sdk
- python313Packages.openinference-instrumentation-openai
- python314Packages.openinference-instrumentation
- python314Packages.openinference-instrumentation-openai
- python314Packages.openinference-instrumentation-claude-agent-sdk
- cai

  :white_check_mark: 2 packages built:

- python313Packages.openinference-semantic-conventions
- python314Packages.openinference-semantic-conventions

---
### `aarch64-darwin` (sandbox = true)

  :x: 7 packages failed to build:

- cai
- python313Packages.openinference-instrumentation
- python313Packages.openinference-instrumentation-claude-agent-sdk
- python313Packages.openinference-instrumentation-openai
- python314Packages.openinference-instrumentation
- python314Packages.openinference-instrumentation-claude-agent-sdk
- python314Packages.openinference-instrumentation-openai

  :white_check_mark: 2 packages built:

- python313Packages.openinference-semantic-conventions
- python314Packages.openinference-semantic-conventions
