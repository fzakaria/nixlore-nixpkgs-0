From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kuma: 2.14.5 -> 3.0.1
Date: Sat, 07 Nov 2026 11:09:21 +0000
Message-ID: <573754.c6706031142@nixpkgs.nixlore.dev>
In-Reply-To: <573754@nixpkgs.nixlore.dev>
References: <573754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573754#issuecomment-6706031142
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 573754`
Commit: [`ab3da4454486544782a4915cd1ceb2b4c1e81572`](https://github.com/NixOS/nixpkgs/commit/ab3da4454486544782a4915cd1ceb2b4c1e81572) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab3da4454486544782a4915cd1ceb2b4c1e81572..pull/573754/head))
Merge: [`6ffdcd243c14b9860d61f4188b4f78d0a36532bc`](https://github.com/NixOS/nixpkgs/commit/6ffdcd243c14b9860d61f4188b4f78d0a36532bc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42365822870/attempts/1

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
  /nix/store/4h3l0cmfgsbjwxiwkz73h9y97v5c4q1m-kuma-dp-3.0.1 \
  /nix/store/v0dn5jg0hxr1q7pmdrb7da7gfc5cvf9w-kumactl-3.0.1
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

  :x: 2 packages failed to build:

- kuma-experimental
- kuma

  :white_check_mark: 2 packages built:

- kuma-cp (kumactl)
- kuma-dp

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- kuma
- kuma-experimental

  :white_check_mark: 2 packages built:

- kuma-cp (kumactl)
- kuma-dp
