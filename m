From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bibtool: fix build with GCC >= 14
Date: Tue, 24 Mar 2026 22:39:14 +0000
Message-ID: <503132.c4121873863@nixpkgs.nixlore.dev>
In-Reply-To: <503132@nixpkgs.nixlore.dev>
References: <503132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503132#issuecomment-4121873863
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503132`
Commit: [`57143660a0b8014df6ba679762e3d8c54165bda7`](https://github.com/NixOS/nixpkgs/commit/57143660a0b8014df6ba679762e3d8c54165bda7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57143660a0b8014df6ba679762e3d8c54165bda7..pull/503132/head))
Merge: [`9f226ca64ac110eb95bac0c060943952a1955d24`](https://github.com/NixOS/nixpkgs/commit/9f226ca64ac110eb95bac0c060943952a1955d24)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23515357134

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503132-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qmrhwi2a3vw2s9j51xbzch1qd2r5qnw2-bibtool-2.68 \
  /nix/store/qw3n1795mhjsdb4qzniw4miqbkwgxgxk-termpdf.py-2022-03-28 \
  /nix/store/s03pq8h691xa5vl5h25g98rw83qlxd6v-termpdf.py-2022-03-28-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503132-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jv4f6qjgj30vwvs9dxa8q05rhqd0x5dk-bibtool-2.68 \
  /nix/store/d7n92ngc9qy3npkn962wjimh0ir9di29-termpdf.py-2022-03-28 \
  /nix/store/bm24rshkc4p78zdh88by0mdz1s30l343-termpdf.py-2022-03-28-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503132-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/094fv0i303mkrbdn09bb3596kds1cql2-bibtool-2.68 \
  /nix/store/3drdh0z4cdd14k8870r0czc7jz2kjziy-termpdf.py-2022-03-28 \
  /nix/store/w9ihgzrx98ghgdxl6512gr6kr01aha1g-termpdf.py-2022-03-28-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503132-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sz4hs44xnnpml6lbb0jnfwhr6n12mp2f-bibtool-2.68 \
  /nix/store/p0szik1zpa8kkli5dy63vc23rq6rdm1c-termpdf.py-2022-03-28 \
  /nix/store/ha66a1z67dzbyjl9lsqp3zw0aisz4ps4-termpdf.py-2022-03-28-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- bibtool
- termpdfpy
- termpdfpy.dist

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- bibtool
- termpdfpy
- termpdfpy.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- bibtool
- termpdfpy
- termpdfpy.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- bibtool
- termpdfpy
- termpdfpy.dist
