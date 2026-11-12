From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat-web: 2.11.3 -> 2.11.5
Date: Thu, 12 Nov 2026 15:29:23 +0000
Message-ID: <586810.c6827896246@nixpkgs.nixlore.dev>
In-Reply-To: <586810@nixpkgs.nixlore.dev>
References: <586810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586810#issuecomment-6827896246
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586810`
Commit: [`cfe8c9ad5a922b2d2afdc89fbb3dd7fdd82c78d0`](https://github.com/NixOS/nixpkgs/commit/cfe8c9ad5a922b2d2afdc89fbb3dd7fdd82c78d0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cfe8c9ad5a922b2d2afdc89fbb3dd7fdd82c78d0..pull/586810/head))
Merge: [`2f701cdd7c40d9a19e5ec095ad20534f9ba54fc5`](https://github.com/NixOS/nixpkgs/commit/2f701cdd7c40d9a19e5ec095ad20534f9ba54fc5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43246892211/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vrc02ds10fbba3qsimj2wpw6wjps696k-fluffychat-linux-2.11.5 \
  /nix/store/gbxgwwcf50ljjzb56w59qv4cpi81yi6g-fluffychat-web-2.11.5 \
  /nix/store/vgxjzgxf06rl92dz3pcmwciqpc06fdsz-fluffychat-web-2.11.5-pubcache \
  /nix/store/dgkk8lvq8rvr5lninjr98mjamx5jmmfa-fluffychat-linux-2.11.5-pubcache \
  /nix/store/yvk6isx7dc9w4bpkwq65nhjhv6rncdrj-fluffychat-linux-2.11.5-debug
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0r5dwdg0rjy80jl8ny7xflkiky5bz58c-fluffychat-linux-2.11.5-debug \
  /nix/store/qa1yak4zmh48s7y77k24dzvjm6qmxp6m-fluffychat-linux-2.11.5-pubcache \
  /nix/store/nsdb6pf2a5v8ifdfy3r30z66c6q9bfh3-fluffychat-web-2.11.5-pubcache \
  /nix/store/vslw8c1ia2wrcq9wj9cgcc53f57g1lg2-fluffychat-web-2.11.5 \
  /nix/store/8apsapbza8b02va1xqb7fmmfvr611kpw-fluffychat-linux-2.11.5
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- fluffychat
- fluffychat-web

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- fluffychat
- fluffychat-web
