From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mhabit: 1.23.8+148 -> 1.23.11+151
Date: Mon, 23 Mar 2026 20:41:11 +0000
Message-ID: <502547.c4113578051@nixpkgs.nixlore.dev>
In-Reply-To: <502547@nixpkgs.nixlore.dev>
References: <502547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502547#issuecomment-4113578051
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502547`
Commit: [`25dd894dc0c5c97d990118eaa14edd6dc430f8df`](https://github.com/NixOS/nixpkgs/commit/25dd894dc0c5c97d990118eaa14edd6dc430f8df) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/25dd894dc0c5c97d990118eaa14edd6dc430f8df..pull/502547/head))
Merge: [`3e086ffc251e10cc71c2285a13eac1e783bdb99b`](https://github.com/NixOS/nixpkgs/commit/3e086ffc251e10cc71c2285a13eac1e783bdb99b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23458901587

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502547-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sgma5wqmcjks0c6lw2mpi3qqr8vb6qg7-mhabit-1.23.11+151 \
  /nix/store/cbm7y024x3ljxfjbmcdfj87a3yi4dn6p-mhabit-1.23.11+151-debug \
  /nix/store/61lsaamddq22542bs2lwdflhd38wy8d7-mhabit-1.23.11+151-pubcache
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502547-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jbpmpvs68dacd4iynrfqir2shr439cl4-mhabit-1.23.11+151 \
  /nix/store/7724rag21lhcmkivhs3x7aavccq3yc6r-mhabit-1.23.11+151-debug \
  /nix/store/ji5fwh9ysnngmp6w4f3sshsrkk23c3nh-mhabit-1.23.11+151-pubcache
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- mhabit
- mhabit.debug
- mhabit.pubcache

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- mhabit
- mhabit.debug
- mhabit.pubcache
