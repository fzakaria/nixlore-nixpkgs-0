From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.blackfire: 2026.11.0 -> 2026.11.3
Date: Sun, 22 Nov 2026 21:00:21 +0000
Message-ID: <591643.c7085711144@nixpkgs.nixlore.dev>
In-Reply-To: <591643@nixpkgs.nixlore.dev>
References: <591643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591643#issuecomment-7085711144
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591643`
Commit: [`a29e38083e816ef649269172e8fbca90ad172f0e`](https://github.com/NixOS/nixpkgs/commit/a29e38083e816ef649269172e8fbca90ad172f0e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a29e38083e816ef649269172e8fbca90ad172f0e..pull/591643/head))
Merge: [`2ae13c3a3cc031d515fa3e044c65315837d94c26`](https://github.com/NixOS/nixpkgs/commit/2ae13c3a3cc031d515fa3e044c65315837d94c26)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45069262976/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ga1pmmwisjamnp5jw26isqimdf2g6jnl-php-blackfire-2026.11.3 \
  /nix/store/nihj8jhy1whqyzcjzcfakff1995rkn4z-php-blackfire-2026.11.3 \
  /nix/store/2s03wla7i1n08r67s6nqjdlwpy2nhr01-php-blackfire-2026.11.3 \
  /nix/store/3kywbsq8anv8s6g7ak11nqwiwcxd5bk3-php-blackfire-2026.11.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i859q582yblgcrkfxzrh9s04d8a74il8-php-blackfire-2026.11.3 \
  /nix/store/i5hrf1a859rdfyy260v8dcn5y4q2yc5k-php-blackfire-2026.11.3 \
  /nix/store/2xhd5rsvrzd9n1idgak65mp9r9mkahcc-php-blackfire-2026.11.3 \
  /nix/store/wqlygi6c1sfgnfrkabip6yqbdkps9wi5-php-blackfire-2026.11.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zlxcx12zqapsd96bniid0x6ajxi0slw9-php-blackfire-2026.11.3 \
  /nix/store/g6icfjf7h7mpm1nvqcg8m3ysfvqvlhd6-php-blackfire-2026.11.3 \
  /nix/store/8h2xd3ir5l3j7gvybbw05qmlkky6pr78-php-blackfire-2026.11.3 \
  /nix/store/mvma46fn8n88ryd7l1igzqk40wc9vfip-php-blackfire-2026.11.3
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- php83Extensions.blackfire
- php84Extensions.blackfire
- php86Extensions.blackfire
- phpExtensions.blackfire (php85Extensions.blackfire)

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- php83Extensions.blackfire
- php86Extensions.blackfire
- phpExtensions.blackfire (php85Extensions.blackfire)
- php84Extensions.blackfire

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- php83Extensions.blackfire
- php84Extensions.blackfire
- phpExtensions.blackfire (php85Extensions.blackfire)
- php86Extensions.blackfire
