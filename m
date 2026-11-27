From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine-full: 12.11.1 -> 12.11.2
Date: Fri, 27 Nov 2026 22:27:33 +0000
Message-ID: <594287.c7229344589@nixpkgs.nixlore.dev>
In-Reply-To: <594287@nixpkgs.nixlore.dev>
References: <594287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594287#issuecomment-7229344589
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594287`
Commit: [`9a4eb305af125bf010f77431f3acc645338d402d`](https://github.com/NixOS/nixpkgs/commit/9a4eb305af125bf010f77431f3acc645338d402d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9a4eb305af125bf010f77431f3acc645338d402d..pull/594287/head))
Merge: [`f8a3da7cceb9f268bc0beeca7bc47c572bdc0f3f`](https://github.com/NixOS/nixpkgs/commit/f8a3da7cceb9f268bc0beeca7bc47c572bdc0f3f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46076511873/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h5sjg4n202q70ck444m31w7zi07d01r1-limine-12.11.2-dev \
  /nix/store/p0z9zxb8pz3cfkmqbgb61p52iwp5f8ll-limine-12.11.2 \
  /nix/store/lfx4c7nxnd2s3gxy3pgfb25233rd76mk-limine-12.11.2-dev \
  /nix/store/c92g8nwpcfd275xd0pygidvysha4h17d-limine-12.11.2-man \
  /nix/store/8qz1nd0g7qj34rf7q04n3wkf67gf17z5-limine-12.11.2-doc \
  /nix/store/c4sz7j3znjmjalnpd9g2bq16d7qx7z8k-limine-12.11.2-doc \
  /nix/store/xm7nkhq2d8abi3mfq6js333f6k2pgybz-limine-12.11.2 \
  /nix/store/lxzh86smhgmfyr8rzrdc0hsjr847kqb1-limine-12.11.2-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/crfg8c5gjiq6y5l7ngz1kj5fd560x7am-limine-12.11.2-man \
  /nix/store/pmgdsbfa6bg69l94hh55i5xk6q2sk9zh-limine-12.11.2-doc \
  /nix/store/i589q6zgydxldac360blqiar9ch6hyg2-limine-12.11.2-dev \
  /nix/store/7841kykf6avq4shj36rva7l0szis301z-limine-12.11.2 \
  /nix/store/gbhnbcnlflvnlgcfwmdin24932s4a9zs-limine-12.11.2 \
  /nix/store/cmkk16893naifshaqcdgrwhf9fj20rmv-limine-12.11.2-doc \
  /nix/store/y11hs0sk5rv03qvkz6bsfzgx93f516d2-limine-12.11.2-man \
  /nix/store/9qcnpdip60njk78c59dl03aq108l4jw1-limine-12.11.2-dev
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- limine
- limine-full

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- limine-full
- limine
