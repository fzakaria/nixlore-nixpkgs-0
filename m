From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openinference-semantic-conventions: 0.1.32 -> 0.1.48
Date: Fri, 23 Oct 2026 00:40:27 +0000
Message-ID: <561483.c6354567467@nixpkgs.nixlore.dev>
In-Reply-To: <561483@nixpkgs.nixlore.dev>
References: <561483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561483#issuecomment-6354567467
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561483`
Commit: [`669f2c82accf3236fc7ab87cb53585dd2671dd8a`](https://github.com/NixOS/nixpkgs/commit/669f2c82accf3236fc7ab87cb53585dd2671dd8a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/669f2c82accf3236fc7ab87cb53585dd2671dd8a..pull/561483/head))
Merge: [`87fd9ce8234c2af988d92208e599f68fe7370df6`](https://github.com/NixOS/nixpkgs/commit/87fd9ce8234c2af988d92208e599f68fe7370df6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39873663825/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mja89ngi5p8mbqfkx7dh5j84gk24jcgs-python3.14-openinference-semantic-conventions-0.1.39-dist \
  /nix/store/i9q85j32l4441vz22ln4mf5nvfr2mhif-python3.13-openinference-semantic-conventions-0.1.39-dist \
  /nix/store/dsi06nlmz67jpd6lbfhdfvyv858bl9c9-python3.14-openinference-semantic-conventions-0.1.39 \
  /nix/store/i4n15i7fkwcmwisd21lg3w2inyb2ajkk-python3.13-openinference-semantic-conventions-0.1.39
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l6xr81h2vl7wnpmqhcvmbx794rfm89cx-python3.13-openinference-semantic-conventions-0.1.39-dist \
  /nix/store/9g9iayzr6irb812bv53nz6x24zcwnhi0-python3.13-openinference-semantic-conventions-0.1.39 \
  /nix/store/276gggvzlkpnm2fgqcl4ymmjr9067lnr-python3.14-openinference-semantic-conventions-0.1.39-dist \
  /nix/store/92ahs3l7ilr4h7jfsaj8ydlzafpfdvy2-python3.14-openinference-semantic-conventions-0.1.39
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zlxzvxvx5shcnxfvll52cdi5qnlncf1q-python3.13-openinference-semantic-conventions-0.1.39 \
  /nix/store/wzgkysx39czci2qpj2ngvl212lx6r4xp-python3.14-openinference-semantic-conventions-0.1.39 \
  /nix/store/r9s1gd70kyg29iqghzmhi40xsj2763cs-python3.14-openinference-semantic-conventions-0.1.39-dist \
  /nix/store/c5cp7sxra57id07dz5l4p7minxmyjdik-python3.13-openinference-semantic-conventions-0.1.39-dist
```
---
### `x86_64-linux`

  :x: 7 packages failed to build:

- python313Packages.openinference-instrumentation
- python313Packages.openinference-instrumentation-openai
- python313Packages.openinference-instrumentation-claude-agent-sdk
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
