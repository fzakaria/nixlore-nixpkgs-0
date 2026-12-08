From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.humanbound-firewall: 0.3.5 -> 0.4.1
Date: Tue, 08 Dec 2026 06:38:25 +0000
Message-ID: <598997.c7508460765@nixpkgs.nixlore.dev>
In-Reply-To: <598997@nixpkgs.nixlore.dev>
References: <598997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598997#issuecomment-7508460765
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 598997`
Commit: [`d4441fcd1926dbe5b2e26a52c127f29cfa4cf381`](https://github.com/NixOS/nixpkgs/commit/d4441fcd1926dbe5b2e26a52c127f29cfa4cf381) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d4441fcd1926dbe5b2e26a52c127f29cfa4cf381..pull/598997/head))
Merge: [`2226948813d7f0014d713281ca5ae6bd3c592802`](https://github.com/NixOS/nixpkgs/commit/2226948813d7f0014d713281ca5ae6bd3c592802)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48001397193/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8qmwadjh6ja9495y6h4fi4jgfky7sqa8-python3.14-humanbound-firewall-0.4.1-dist \
  /nix/store/0r0zwnlm8bj7h6g5yw1422mgs49afi1y-python3.13-humanbound-firewall-0.4.1 \
  /nix/store/lcinw3155wz9pg6lnh7i503r1xd342f5-python3.13-humanbound-firewall-0.4.1-dist \
  /nix/store/xkjyjhyg4rn3s17rz2b0xlkd91madr6r-python3.14-humanbound-firewall-0.4.1
```
---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- humanbound

  :white_check_mark: 2 packages built:

- python313Packages.humanbound-firewall
- python314Packages.humanbound-firewall
