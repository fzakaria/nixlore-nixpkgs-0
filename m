From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-sat: 1.9.dev15 -> 1.9.dev27
Date: Fri, 11 Dec 2026 11:20:25 +0000
Message-ID: <600677.c7618758714@nixpkgs.nixlore.dev>
In-Reply-To: <600677@nixpkgs.nixlore.dev>
References: <600677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600677#issuecomment-7618758714
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 600677`
Commit: [`dd36094d9fb486b40f28d397db5ae2cce6935561`](https://github.com/NixOS/nixpkgs/commit/dd36094d9fb486b40f28d397db5ae2cce6935561) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dd36094d9fb486b40f28d397db5ae2cce6935561..pull/600677/head))
Merge: [`65baf52e80731a8678b1663601c491bf799ff075`](https://github.com/NixOS/nixpkgs/commit/65baf52e80731a8678b1663601c491bf799ff075)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48769846134/attempts/1

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1df60cc9a56x5qv2pmiyc37pifqy4sm9-python3.14-python-sat-1.9.dev27-dist \
  /nix/store/5fxwyrxl5hsz72m8s8499cdmbi8xx5n7-python3.14-python-sat-1.9.dev27 \
  /nix/store/1k10nkvayx1n7jdjakkfqj2lwia2zqcf-python3.13-python-sat-1.9.dev27-dist \
  /nix/store/4gb80i4q5kwqdrfqmidav325kiy1lxlp-python3.13-python-sat-1.9.dev27
```
---
### `aarch64-linux`

  :x: 1 package failed to build:

- portmod

  :white_check_mark: 2 packages built:

- python314Packages.python-sat
- python313Packages.python-sat
