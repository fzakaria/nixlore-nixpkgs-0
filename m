From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blink-qt: 7.1.3 -> 7.4.0
Date: Sun, 22 Nov 2026 19:57:23 +0000
Message-ID: <591794.c7084813678@nixpkgs.nixlore.dev>
In-Reply-To: <591794@nixpkgs.nixlore.dev>
References: <591794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591794#issuecomment-7084813678
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591794`
Commit: [`7d9b075d38726d577dfc41842b06714aea80e46e`](https://github.com/NixOS/nixpkgs/commit/7d9b075d38726d577dfc41842b06714aea80e46e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d9b075d38726d577dfc41842b06714aea80e46e..pull/591794/head))
Merge: [`d3823ec73fde26a1e11e012fafa26686e125004c`](https://github.com/NixOS/nixpkgs/commit/d3823ec73fde26a1e11e012fafa26686e125004c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45063455143/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5bvaql5kzxv7dlqf2xssa97hp4fyg2ri-blink-qt-7.4.0 \
  /nix/store/4bqxc8bah98zl16chgai6ak6yzcdzrqp-blink-qt-7.4.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0lmcn9fxgs3zyjvmrvjgs9zr27vqhnzp-blink-qt-7.4.0 \
  /nix/store/gw38rcnlkxqm05j2s0ivcqpdsbwx9mnw-blink-qt-7.4.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- blink-qt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- blink-qt
