From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiostream: 0.7.2 -> 0.8.1
Date: Thu, 22 Oct 2026 02:40:59 +0000
Message-ID: <566454.c6331372897@nixpkgs.nixlore.dev>
In-Reply-To: <566454@nixpkgs.nixlore.dev>
References: <566454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566454#issuecomment-6331372897
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566454`
Commit: [`09c087e57d3daaef2082f34a07308c2ed6cc81fa`](https://github.com/NixOS/nixpkgs/commit/09c087e57d3daaef2082f34a07308c2ed6cc81fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/09c087e57d3daaef2082f34a07308c2ed6cc81fa..pull/566454/head))
Merge: [`032bfc3411048f857cf644803734d590dd175971`](https://github.com/NixOS/nixpkgs/commit/032bfc3411048f857cf644803734d590dd175971)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39712397377/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ymk99zdxwrakwrl4iarha6b12k93acxh-python3.13-aiostream-0.8.1-dist \
  /nix/store/7pw51zq7k32px85p4ldy5za88ai2yax9-python3.13-aiostream-0.8.1 \
  /nix/store/1f546sq4f7zfpfwqyp4wvy2imhf6i0f0-python3.14-aiostream-0.8.1-dist \
  /nix/store/3x5lshwy2qqjjbsgbnvikng9hhpv6gch-python3.14-aiostream-0.8.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j9jm41drgscxfv7lx2kg05bhai8rimp3-python3.13-aiostream-0.8.1-dist \
  /nix/store/2f9d1sdqk13ihfs2hqkfrij1cgl98nrj-python3.14-aiostream-0.8.1-dist \
  /nix/store/5b1d6hwzk6llglh07b9bc4d7g65z7dzj-python3.14-aiostream-0.8.1 \
  /nix/store/g6xvwq7anildzvnhbh4mwvyqpqxy0mvf-python3.13-aiostream-0.8.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/37wspr79c2cacfbprn8222vzhs6pj97q-python3.14-aiostream-0.8.1 \
  /nix/store/p7y9zacf6rxki3f4hl92jmspfkhf9jms-python3.13-aiostream-0.8.1 \
  /nix/store/81wdq5zkhnycqab1gnzvpiy912anh77f-python3.13-aiostream-0.8.1-dist \
  /nix/store/9jin14qm9j0261lik0ilb0br7sx4hvqh-python3.14-aiostream-0.8.1-dist
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python314Packages.vdirsyncer
- python313Packages.vdirsyncer
- vdirsyncer
- khal

  :white_check_mark: 2 packages built:

- python313Packages.aiostream
- python314Packages.aiostream

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.vdirsyncer
- python314Packages.vdirsyncer
- khal
- vdirsyncer

  :white_check_mark: 2 packages built:

- python313Packages.aiostream
- python314Packages.aiostream

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- khal
- python313Packages.vdirsyncer
- python314Packages.vdirsyncer
- vdirsyncer

  :white_check_mark: 2 packages built:

- python313Packages.aiostream
- python314Packages.aiostream
