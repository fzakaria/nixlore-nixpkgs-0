From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototext: 0.3.6 -> 0.4.0
Date: Sat, 28 Nov 2026 09:09:24 +0000
Message-ID: <594456.c7237052743@nixpkgs.nixlore.dev>
In-Reply-To: <594456@nixpkgs.nixlore.dev>
References: <594456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594456#issuecomment-7237052743
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594456`
Commit: [`ec04d18e656c7285389f0a1f97505eaa6f7433d5`](https://github.com/NixOS/nixpkgs/commit/ec04d18e656c7285389f0a1f97505eaa6f7433d5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ec04d18e656c7285389f0a1f97505eaa6f7433d5..pull/594456/head))
Merge: [`e303c28eff9affff6fa0cec312dcdd82aafb6c63`](https://github.com/NixOS/nixpkgs/commit/e303c28eff9affff6fa0cec312dcdd82aafb6c63)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46128028955/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wvrcx1vx9q7w0xbg0nq689s3jh4d8r4q-reproto-0.3.6-dist \
  /nix/store/2w3s1kg0ybniq1rrkh7ra6i9d6i79jjv-prototext-0.4.0 \
  /nix/store/blyz0pspv39j01zyb8khy7xbyndrhcq3-reproto-0.3.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lysal64vczvghbs57hfm6c81r67wv4dz-reproto-0.3.6 \
  /nix/store/5jyyhssimr50qspis6f7am4gdxfxd46n-prototext-0.4.0 \
  /nix/store/wfgcmsvfxr4blwkchp284npi2sjv2qy3-reproto-0.3.6-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8ids4x6b39il7w5ac7pd9792riyhm1xw-prototext-0.4.0 \
  /nix/store/gixchckgx6hxs1n6fhghd045kgj637h9-reproto-0.3.6 \
  /nix/store/aq23jrwmrp6mcix9kkgp6ni221qry9r6-reproto-0.3.6-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- prototext
- reproto

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- prototext
- reproto

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- prototext
- reproto
