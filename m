From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgsrip: 0.2.1 -> 0.3.0
Date: Tue, 24 Nov 2026 04:56:56 +0000
Message-ID: <592338.c7122483838@nixpkgs.nixlore.dev>
In-Reply-To: <592338@nixpkgs.nixlore.dev>
References: <592338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592338#issuecomment-7122483838
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592338`
Commit: [`b9e7c4644871522ba936cef8e5dd16799917e397`](https://github.com/NixOS/nixpkgs/commit/b9e7c4644871522ba936cef8e5dd16799917e397) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b9e7c4644871522ba936cef8e5dd16799917e397..pull/592338/head))
Merge: [`b34258f10e170787e96ded3f87c0aba0a9345bee`](https://github.com/NixOS/nixpkgs/commit/b34258f10e170787e96ded3f87c0aba0a9345bee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45328272921/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rfqcaaqjrc5ak8w6x5b9m86qag9j95lx-pgsrip-0.3.0 \
  /nix/store/hx5qd2dhnigz21rbz1xrn6flln04hb1k-pgsrip-0.3.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ijrdhn362434r7anzmxf0x5slig7ndls-pgsrip-0.3.0 \
  /nix/store/989ad1y2nvqz9fr48z7jw75ynganzaa5-pgsrip-0.3.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pgsrip

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pgsrip

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- pgsrip
