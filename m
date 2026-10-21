From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] templ: 0.3.1020 -> 0.3.1118
Date: Wed, 21 Oct 2026 07:45:21 +0000
Message-ID: <570519.c6310817137@nixpkgs.nixlore.dev>
In-Reply-To: <570519@nixpkgs.nixlore.dev>
References: <570519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570519#issuecomment-6310817137
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570519`
Commit: [`a7c2800b6bca4c59736d5e1f0c21c70dfbf8d8f5`](https://github.com/NixOS/nixpkgs/commit/a7c2800b6bca4c59736d5e1f0c21c70dfbf8d8f5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a7c2800b6bca4c59736d5e1f0c21c70dfbf8d8f5..pull/570519/head))
Merge: [`d0ad3f943b368d9371a9fd3dac7349ad3382b979`](https://github.com/NixOS/nixpkgs/commit/d0ad3f943b368d9371a9fd3dac7349ad3382b979)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39562690874/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q1ycbn8dn6slzsr0swnd8n8ak88im8rr-gowebly-3.1.0 \
  /nix/store/wvqfb1fhm505cagy8rryd10ia6i525rl-readeck-0.23.4 \
  /nix/store/vsjymgpbvg02ga9l95ysm9vmsmq6cs8v-templ-0.3.1070
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0ysyfyzc3bhrkygg4ymhv27063ginnvy-gowebly-3.1.0 \
  /nix/store/rvlkjcvpvl9snvl8042fpq7ly0nsflh1-templ-0.3.1070 \
  /nix/store/5f62ciiryg7glg14za0249y4zwd818ff-readeck-0.23.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nz23j0cam6fb96s7ixwpj6lh4vnqzsx9-templ-0.3.1070 \
  /nix/store/np61wj7ns7hgqqpqhrqvmpa0rn4j4h0r-readeck-0.23.4 \
  /nix/store/xn603kvgnchff8zia1y2w5ayjyagcpsi-gowebly-3.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- templ
- gowebly
- readeck

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- templ
- gowebly
- readeck

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- gowebly
- readeck
- templ
