From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libewf-legacy: 20140816 -> 20140817
Date: Thu, 22 Oct 2026 01:49:11 +0000
Message-ID: <566752.c6330726202@nixpkgs.nixlore.dev>
In-Reply-To: <566752@nixpkgs.nixlore.dev>
References: <566752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566752#issuecomment-6330726202
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566752`
Commit: [`428bf98a5773879292cb67ac8825503632d282a1`](https://github.com/NixOS/nixpkgs/commit/428bf98a5773879292cb67ac8825503632d282a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/428bf98a5773879292cb67ac8825503632d282a1..pull/566752/head))
Merge: [`3f8a4810b5861fe6dfb2234175ee0f93d12629b8`](https://github.com/NixOS/nixpkgs/commit/3f8a4810b5861fe6dfb2234175ee0f93d12629b8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39707205035/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5xyy3sp03fnzl0ybxch5q0anc89bbdhq-testdisk-7.2 \
  /nix/store/a2bsc09p6pxj0m0m0i804hr74wg49v89-testdisk-7.2-man \
  /nix/store/pnjakl5swm5xv9crnam8j8xq4y8a0dnm-testdisk-7.2-doc \
  /nix/store/fk8idf8g4dk9qzzwp12yndzkk59s4cn1-guymager-0.8.13 \
  /nix/store/yw1q96cyzf1zn687g12byw1snj5jr58a-autopsy-4.23.1 \
  /nix/store/jg8y1w2cc1g51s2lihvxvz3gwqrav5lr-testdisk-7.2-doc \
  /nix/store/ja3msx6lldglr9ykf8lvbrwg6rm9pswg-testdisk-7.2-man \
  /nix/store/5bgy3rm3qvyddp8kfnfxmhrk87xkb8k3-libewf-legacy-20140817 \
  /nix/store/bvhivlqxm69bmkinhplbzry1sxkyq20k-testdisk-7.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w1dhzndnac5pm2xcirj4879bnz0cpf97-libewf-legacy-20140817 \
  /nix/store/d10nrhphwhh4bgq1ndcpiphbq4n49jx3-testdisk-7.2-doc \
  /nix/store/f5asbbwk5wvandq3002w0i6zfi5m6y6s-testdisk-7.2-doc \
  /nix/store/shv0zr3bwya3d4cz687w2c2kkw2wm0r8-testdisk-7.2-man \
  /nix/store/w26ip6jf50phmjaphlbq6jnwrinjpca3-testdisk-7.2-man \
  /nix/store/7fdw6s9gn3gpxxqn3hma8a52csqikk5n-testdisk-7.2 \
  /nix/store/d5ajpn4v2lhrqpvd8zw1hs3llxcrb7ni-testdisk-7.2 \
  /nix/store/j142ciz2d2q50hcndkrvgiwq6hhjdayk-guymager-0.8.13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v88l13mcs7jij44kzvr94ygnhw9skzhx-libewf-legacy-20140817
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- libewf-legacy
- testdisk
- testdisk-qt
- guymager
- autopsy

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- libewf-legacy
- testdisk
- testdisk-qt
- guymager

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- testdisk
- testdisk-qt

  :white_check_mark: 1 package built:

- libewf-legacy
