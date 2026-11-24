From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fromager: 0.103.0 -> 0.104.0
Date: Tue, 24 Nov 2026 07:52:51 +0000
Message-ID: <591820.c7125474574@nixpkgs.nixlore.dev>
In-Reply-To: <591820@nixpkgs.nixlore.dev>
References: <591820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591820#issuecomment-7125474574
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591820`
Commit: [`4f20b33a17bca6ae2bce322e1989d3aa88d39835`](https://github.com/NixOS/nixpkgs/commit/4f20b33a17bca6ae2bce322e1989d3aa88d39835) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4f20b33a17bca6ae2bce322e1989d3aa88d39835..pull/591820/head))
Merge: [`ac20b0ff5b787663de6667a801a067c76f5b884f`](https://github.com/NixOS/nixpkgs/commit/ac20b0ff5b787663de6667a801a067c76f5b884f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45350212765/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xarrkmr0p7j39vs9n9b81fnhpfd6qjqq-fromager-0.104.0-dist \
  /nix/store/bgcfnk82vd72hx7p9cgyj863mjdq7x0c-fromager-0.104.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/swkshxha1s69awaxjp2av4xgjap0i9da-fromager-0.104.0-dist \
  /nix/store/0m00bv11pa24kpfcs4xyz3jyxd7x3qy9-fromager-0.104.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9wkvppan05z06wiq7l52f53f6b3b9gb6-fromager-0.104.0-dist \
  /nix/store/ffaqzi61c7lggr6bmh13yl5hqd9zwh8y-fromager-0.104.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fromager

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fromager

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fromager
