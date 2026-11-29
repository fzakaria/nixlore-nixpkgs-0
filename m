From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.elevenlabs: 2.79.0 -> 2.80.0
Date: Sun, 29 Nov 2026 05:44:43 +0000
Message-ID: <594885.c7251434337@nixpkgs.nixlore.dev>
In-Reply-To: <594885@nixpkgs.nixlore.dev>
References: <594885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594885#issuecomment-7251434337
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594885`
Commit: [`4bc9a7f6666d6f4a872282eeb17c1241e14d7ae9`](https://github.com/NixOS/nixpkgs/commit/4bc9a7f6666d6f4a872282eeb17c1241e14d7ae9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4bc9a7f6666d6f4a872282eeb17c1241e14d7ae9..pull/594885/head))
Merge: [`3fa6f686ddba9297ec43d86b5d81cb759b988b51`](https://github.com/NixOS/nixpkgs/commit/3fa6f686ddba9297ec43d86b5d81cb759b988b51)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46229854129/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w0zg8xpr5j6s0sh4rnrplaf0qlqnfpz4-homeassistant-test-elevenlabs-2026.11.3 \
  /nix/store/yldksxfjcpvrxgqz43kqdlni7bppaz3r-python3.13-elevenlabs-2.80.0-dist \
  /nix/store/4illa9wn0nmkzlfrhwsppvpfy8928vgg-python3.14-elevenlabs-2.80.0-dist \
  /nix/store/q4lwzm34d32594av2nr8j42cxnq8d9y0-python3.14-elevenlabs-2.80.0 \
  /nix/store/8jlj1vy04ipmrs5y9bhhb8bz397m19vf-python3.13-elevenlabs-2.80.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2j4sdz84grqlkfysxkzvfj1nimbk0k02-python3.13-elevenlabs-2.80.0 \
  /nix/store/wwgibdm16bkmxrjpad0y3dj3x12h1yc3-python3.14-elevenlabs-2.80.0 \
  /nix/store/cvbbaqyyhbxj27cbdr9aiwzw8hwfml0z-python3.14-elevenlabs-2.80.0-dist \
  /nix/store/xmnn14h3565hqrxknwrg6zh7a0ak1cnw-python3.13-elevenlabs-2.80.0-dist \
  /nix/store/yisnaw18ady1xqf95hq2lfz6zl5a9ng3-homeassistant-test-elevenlabs-2026.11.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/138r1mniybf9a7c6y0y4d4vi9cli1vk3-python3.13-elevenlabs-2.80.0 \
  /nix/store/2hnz9mkrkcky3pdqq03s1rlqykisc97i-python3.14-elevenlabs-2.80.0-dist \
  /nix/store/y6y79gchy7nxv9w0fjl4jfc8fczsk7ll-python3.13-elevenlabs-2.80.0-dist \
  /nix/store/51d9fmxpwfw8m7g7762w4nxc9jv255l9-python3.14-elevenlabs-2.80.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.elevenlabs
- python314Packages.elevenlabs
- tests.home-assistant-components.elevenlabs

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.elevenlabs
- python314Packages.elevenlabs
- tests.home-assistant-components.elevenlabs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.elevenlabs
- python314Packages.elevenlabs
