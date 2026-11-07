From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kuma-dp: 2.14.5 -> 3.0.1
Date: Sat, 07 Nov 2026 11:02:17 +0000
Message-ID: <573756.c6705960780@nixpkgs.nixlore.dev>
In-Reply-To: <573756@nixpkgs.nixlore.dev>
References: <573756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573756#issuecomment-6705960780
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 573756`
Commit: [`390b8992ed4db411b80ec03eef50cc8440d66e01`](https://github.com/NixOS/nixpkgs/commit/390b8992ed4db411b80ec03eef50cc8440d66e01) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/390b8992ed4db411b80ec03eef50cc8440d66e01..pull/573756/head))
Merge: [`70e33ceefb055a043aa268ecf60e5ce026c4b1a4`](https://github.com/NixOS/nixpkgs/commit/70e33ceefb055a043aa268ecf60e5ce026c4b1a4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42365444372/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0x2zxrgk49z2yqhy3qvd7720sddscd99-kumactl-3.0.1 \
  /nix/store/vjsspr06w27hhz9hg8gjy427ha8yk406-kuma-dp-3.0.1 \
  /nix/store/bkp3zk6j614nj8qhmn0n8basaf976s3g-kuma-experimental-3.0.1 \
  /nix/store/p5vm89grpda1c3yqcyc9jjx3r98q8dff-kuma-3.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mcjfylfkgxhjfl3gbzb702hmh8kqwgyh-kuma-experimental-3.0.1 \
  /nix/store/v0dn5jg0hxr1q7pmdrb7da7gfc5cvf9w-kumactl-3.0.1 \
  /nix/store/4h3l0cmfgsbjwxiwkz73h9y97v5c4q1m-kuma-dp-3.0.1 \
  /nix/store/70phlpx2ivib1vg2vxppvqkadl15cz32-kuma-3.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hqv1vcpcmkzavxg6rm90khxxp09s54g0-kuma-dp-3.0.1 \
  /nix/store/pwsgjcg6849y98fgayz8rwd0saj6xk1b-kumactl-3.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- kuma
- kuma-experimental
- kumactl (kuma-cp)
- kuma-dp

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- kuma
- kuma-experimental
- kumactl (kuma-cp)
- kuma-dp

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- kuma
- kuma-experimental

  :white_check_mark: 2 packages built:

- kuma-cp (kumactl)
- kuma-dp
