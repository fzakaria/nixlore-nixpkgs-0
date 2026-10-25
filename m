From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httplib: 0.58.0 -> 0.66.0
Date: Sun, 25 Oct 2026 06:52:45 +0000
Message-ID: <572331.c6394583088@nixpkgs.nixlore.dev>
In-Reply-To: <572331@nixpkgs.nixlore.dev>
References: <572331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572331#issuecomment-6394583088
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 572331`
Commit: [`9d443a73c7ad6ac509e91faf110164bde03e16b0`](https://github.com/NixOS/nixpkgs/commit/9d443a73c7ad6ac509e91faf110164bde03e16b0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9d443a73c7ad6ac509e91faf110164bde03e16b0..pull/572331/head))
Merge: [`2c31e5b4251f11d811b22f46103e9d35bf68355a`](https://github.com/NixOS/nixpkgs/commit/2c31e5b4251f11d811b22f46103e9d35bf68355a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40168152467/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lzrx8956s3rp8hq029wxx98c57ymi9sf-bb-launcher-16.12 \
  /nix/store/rk16k1l7pmj6bhbylc2hv5baddg439cm-shadps4-qtlauncher-0-unstable-2026-10-14 \
  /nix/store/kalisf41c5ab6law31wpaywjdp2nl2p7-zeal-0.9.1 \
  /nix/store/hcqkm176zd655yygbqmczzn3f6qk5g72-descent3-1.5.0-beta-unstable-2026-09-16 \
  /nix/store/khklvplvjrcrw0m6dc70qdg0qpfnkp9f-shadps4-0.20.0 \
  /nix/store/sj95g4q5pfcvabdwirr342v09lk7wksx-descent3-unwrapped-1.5.0-beta-unstable-2026-09-16 \
  /nix/store/r7mfl1xikgnnha6h2gapicbijsj1cf5h-beammp-launcher-2.8.1 \
  /nix/store/jdg0s6viv6667y13chwrkbl0fkr9hg61-httplib-0.62.0 \
  /nix/store/grk3r0wzd1n2m5cgvncq6s33gff9i2lm-azahar-2126.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mwghspbgw8qxfk7h8hxcyxnzly42m4cs-zeal-0.9.1 \
  /nix/store/r678j9bh0hx6jj7cirsk19hshkwvqy5h-descent3-1.5.0-beta-unstable-2026-09-16 \
  /nix/store/2675l30h25jwa73rsa0nmc5rylxnww5n-httplib-0.62.0 \
  /nix/store/sgdbvz54y1zdgmsnrv471in81j0n6hhc-beammp-launcher-2.8.1 \
  /nix/store/hqgcla9dgmbn5fdpn9f1hcbddr4ic2gr-descent3-unwrapped-1.5.0-beta-unstable-2026-09-16 \
  /nix/store/kk7dfnpps3q772qi9ihn1bd9g9q3nsl3-azahar-2126.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ymwrlfj2krqkp1r4gbb0jwn8i9cz7g4a-httplib-0.62.0 \
  /nix/store/2fakhkxcxlj9fm4hy8if35iwfpsg6hxk-zeal-0.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- beammp-launcher
- bb-launcher
- descent3-unwrapped
- httplib
- shadps4
- shadps4-qtlauncher
- zeal
- descent3
- azahar

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- beammp-launcher
- descent3-unwrapped
- httplib
- descent3
- zeal
- azahar

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- azahar

  :white_check_mark: 2 packages built:

- httplib
- zeal
