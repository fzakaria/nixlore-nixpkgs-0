From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ouster-sdk: 1.0.1 -> 2.0.0
Date: Fri, 27 Nov 2026 23:51:06 +0000
Message-ID: <594143.c7230455891@nixpkgs.nixlore.dev>
In-Reply-To: <594143@nixpkgs.nixlore.dev>
References: <594143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594143#issuecomment-7230455891
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594143`
Commit: [`1fc57a36bb3bd49de887315c8d1ee59e24185488`](https://github.com/NixOS/nixpkgs/commit/1fc57a36bb3bd49de887315c8d1ee59e24185488) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1fc57a36bb3bd49de887315c8d1ee59e24185488..pull/594143/head))
Merge: [`06cb645486d5947c960421645e06cd99fe9e8c22`](https://github.com/NixOS/nixpkgs/commit/06cb645486d5947c960421645e06cd99fe9e8c22)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46079346246/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mdhda7vwi61kyg9mdh66z7j2whckkrma-python3.14-ouster-sdk-2.0.0-dist \
  /nix/store/8la26b7pf2ayng7gizmb66bprv3w6my4-python3.14-ouster-sdk-2.0.0-dist \
  /nix/store/whgign4fv6dyaf9nksrsbnpihi72vyg7-python3.14-ouster-sdk-2.0.0 \
  /nix/store/inl6b1a3nwx6fbld9s6i7l15kp5dk4h3-ouster-sdk-2.0.0 \
  /nix/store/ascmj4s06m2rjf7r9g8yi40ajqz7vlx4-python3.13-ouster-sdk-2.0.0 \
  /nix/store/7nl46y9kbga07amc4llp4rzcq2k47cs3-python3.14-ouster-sdk-2.0.0 \
  /nix/store/fl4fjblap3ls8qgbs4cxgps3dg7pgagf-python3.13-ouster-sdk-2.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vsb5a9bp1b2rzby7zc41kzzhq7xs14cr-python3.13-ouster-sdk-2.0.0-dist \
  /nix/store/ffp6sfkw7v4cv9yb4aplkpszjfy8pifi-python3.14-ouster-sdk-2.0.0 \
  /nix/store/3fpk1gnf7f8wvji42p11f11jbr5fd62r-ouster-sdk-2.0.0 \
  /nix/store/6gnd1br7836yf2dcqbdqqjlv2ybfmjx4-python3.13-ouster-sdk-2.0.0 \
  /nix/store/d7r2pzf5j978ki29v2ywqnw9bd5jbwc0-python3.14-ouster-sdk-2.0.0-dist \
  /nix/store/nvh7wfh8h4nhka2n8mi7q856g7586ffa-python3.14-ouster-sdk-2.0.0-dist \
  /nix/store/n75hskd0ysc327pqzqr7c11r2h1xf29h-python3.14-ouster-sdk-2.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/902m5hzhgznrwix27aba7638pz1znlbd-ouster-sdk-2.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- ouster-sdk
- python314Packages.ouster-sdk
- ouster-cli
- python313Packages.ouster-sdk

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- ouster-sdk
- python314Packages.ouster-sdk
- ouster-cli
- python313Packages.ouster-sdk

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- ouster-cli
- python313Packages.ouster-sdk
- python314Packages.ouster-sdk

  :white_check_mark: 1 package built:

- ouster-sdk
