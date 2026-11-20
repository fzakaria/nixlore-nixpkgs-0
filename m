From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapillary_tools: 0.15.0 -> 0.15.1
Date: Fri, 20 Nov 2026 21:40:39 +0000
Message-ID: <590702.c7051279194@nixpkgs.nixlore.dev>
In-Reply-To: <590702@nixpkgs.nixlore.dev>
References: <590702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590702#issuecomment-7051279194
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590702`
Commit: [`4ea0af01691da5bd6716d85fc5bb1b90453e40b6`](https://github.com/NixOS/nixpkgs/commit/4ea0af01691da5bd6716d85fc5bb1b90453e40b6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4ea0af01691da5bd6716d85fc5bb1b90453e40b6..pull/590702/head))
Merge: [`32a361300ce36d894125f37fe9eeb89cdbd6b8f8`](https://github.com/NixOS/nixpkgs/commit/32a361300ce36d894125f37fe9eeb89cdbd6b8f8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44820596988/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f8yjz895s8dzbc1aixnm5c3yc6bi77l7-mapillary-tools-0.15.1-dist \
  /nix/store/wgnqv95ygp6pawk64yz5gikk8dqnr4q3-mapillary-tools-0.15.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vkljy5yq2kpgalrmsaxr43f46dmxida0-mapillary-tools-0.15.1 \
  /nix/store/mpsafj3lv9swjv7gaqy8jp6cmpkizny8-mapillary-tools-0.15.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mapillary_tools

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mapillary_tools

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mapillary_tools
