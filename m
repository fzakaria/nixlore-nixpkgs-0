From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.mupen64plus: 0-unstable-2026-09-12 -> 0-unstable-2026-10-01
Date: Wed, 21 Oct 2026 22:05:16 +0000
Message-ID: <568440.c6327575860@nixpkgs.nixlore.dev>
In-Reply-To: <568440@nixpkgs.nixlore.dev>
References: <568440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568440#issuecomment-6327575860
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568440`
Commit: [`b23b69515acb95635860e4aff28f7323596cd08d`](https://github.com/NixOS/nixpkgs/commit/b23b69515acb95635860e4aff28f7323596cd08d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b23b69515acb95635860e4aff28f7323596cd08d..pull/568440/head))
Merge: [`2f242fa54bac2d188ed268bfb8fb12e7892aeacd`](https://github.com/NixOS/nixpkgs/commit/2f242fa54bac2d188ed268bfb8fb12e7892aeacd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39652575606/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/691jsjys0pb4wrzn075lzmgp0ig38w0w-retroarch-with-cores-1.22.2 \
  /nix/store/6nc2cymmswxv6i2a2pzj752jcrnrbja2-libretro-mupen64plus-next-0-unstable-2026-10-01 \
  /nix/store/vawyfn8rlp8kggf11j311p8328xh2cdk-retroarch-with-cores-1.22.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aiz2yga7gz3bjbzpshsa11rdhs683vm8-retroarch-with-cores-1.22.2 \
  /nix/store/ldn09ssn7l4cvipsws2a34rf98a1sjh5-retroarch-with-cores-1.22.2 \
  /nix/store/vk4wj1w5kn4vc3y5jz1hw201b9yz6li7-libretro-mupen64plus-next-0-unstable-2026-10-01
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.mupen64plus
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.mupen64plus
- retroarch-free
- retroarch-full

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
