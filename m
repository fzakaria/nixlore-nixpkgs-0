From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arnis: 3.4.0 -> 3.5.0
Date: Tue, 24 Nov 2026 06:58:38 +0000
Message-ID: <592140.c7124484775@nixpkgs.nixlore.dev>
In-Reply-To: <592140@nixpkgs.nixlore.dev>
References: <592140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592140#issuecomment-7124484775
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592140`
Commit: [`8fee60111fe9dd4ad1b627308e7909cb45c014f3`](https://github.com/NixOS/nixpkgs/commit/8fee60111fe9dd4ad1b627308e7909cb45c014f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8fee60111fe9dd4ad1b627308e7909cb45c014f3..pull/592140/head))
Merge: [`0ca6cd948fb7b5c2bbf10e6feb690b70674720d7`](https://github.com/NixOS/nixpkgs/commit/0ca6cd948fb7b5c2bbf10e6feb690b70674720d7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45338823722/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w4i92cxg1am9q17f3b5yf7m1axrd54h9-arnis-3.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5fnsigqdkyiycr8j011i8p7csmzam53r-arnis-3.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- arnis

---
### `aarch64-linux`

  :x: 1 package failed to build:

- arnis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- arnis
