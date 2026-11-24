From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-compliance: 1.16.0 -> 1.17.2
Date: Tue, 24 Nov 2026 21:56:02 +0000
Message-ID: <592466.c7145581596@nixpkgs.nixlore.dev>
In-Reply-To: <592466@nixpkgs.nixlore.dev>
References: <592466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592466#issuecomment-7145581596
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592466`
Commit: [`bb670ca8d2213b1ef8ac9dd18d20af61e573c696`](https://github.com/NixOS/nixpkgs/commit/bb670ca8d2213b1ef8ac9dd18d20af61e573c696) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bb670ca8d2213b1ef8ac9dd18d20af61e573c696..pull/592466/head))
Merge: [`f039da4b093c7ae2e6a0e43db6fd13a8fa649382`](https://github.com/NixOS/nixpkgs/commit/f039da4b093c7ae2e6a0e43db6fd13a8fa649382)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45494014078/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/10h3n2pbzyp6j9k70f1dhjgy2qgq9isp-terraform-compliance-1.17.2-dist \
  /nix/store/5lnzvichvywby517y1rh90q5kvsbkvjl-terraform-compliance-1.17.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3pvnldlmm985517wy3hfbk86xzg1xh4s-terraform-compliance-1.17.2 \
  /nix/store/ifsgds1brlrshbk9q7gi6lhd22g27x53-terraform-compliance-1.17.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xl3b3bgpzqj1waz7bxj64j365brm1kdk-terraform-compliance-1.17.2-dist \
  /nix/store/n22vapam89mndkf8ghhma28qlriq5ddi-terraform-compliance-1.17.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- terraform-compliance

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- terraform-compliance

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- terraform-compliance
