From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stable-diffusion-cpp-cuda: master-951-f89d9b1 -> master-982-0518b34
Date: Thu, 22 Oct 2026 13:53:40 +0000
Message-ID: <564955.c6342486673@nixpkgs.nixlore.dev>
In-Reply-To: <564955@nixpkgs.nixlore.dev>
References: <564955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564955#issuecomment-6342486673
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 564955`
Commit: [`02d6479aa8c854484262e9a6965c4b1a6b7c15db`](https://github.com/NixOS/nixpkgs/commit/02d6479aa8c854484262e9a6965c4b1a6b7c15db) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/02d6479aa8c854484262e9a6965c4b1a6b7c15db..pull/564955/head))
Merge: [`bd925c57c6df773d0e9348830283c57259a43d5b`](https://github.com/NixOS/nixpkgs/commit/bd925c57c6df773d0e9348830283c57259a43d5b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39770331463/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sv6rj8qqsc2j64zrp8z7rjfh5cmyyxvh-stable-diffusion-cpp-master-982-0518b34-dev \
  /nix/store/5b9pa6jfpha0wq5zc0ffmdwvv3j8bmsf-stable-diffusion-cpp-master-982-0518b34 \
  /nix/store/gf806b30spj6x1cykgciwcp9c3za60hv-stable-diffusion-cpp-master-982-0518b34 \
  /nix/store/m0p11xajjwx6xjmp2xqpm281q8csn9sf-stable-diffusion-cpp-master-982-0518b34-dev \
  /nix/store/zk0rw0j09bnv7sxbb28zzk0vjsdaxns1-stable-diffusion-cpp-master-982-0518b34 \
  /nix/store/swqbp44fba7gw7ssg06mv29y20sblwvp-stable-diffusion-cpp-master-982-0518b34-dev \
  /nix/store/99viv2n9acvsa9acflqa6apm1kf5wrm8-stable-diffusion-cpp-master-982-0518b34 \
  /nix/store/ncvpz31f0slrpmi3n8w5nd36kh7ym59v-stable-diffusion-cpp-master-982-0518b34-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gy6xzfpdrmry44yh2hw7vaq842w11b0n-stable-diffusion-cpp-master-982-0518b34 \
  /nix/store/l4y5am8fa512rxi0ym9wbc7l79dh90cl-stable-diffusion-cpp-master-982-0518b34 \
  /nix/store/z495n9wzrbw9j5y51kzgdnr236ckyz6r-stable-diffusion-cpp-master-982-0518b34-dev \
  /nix/store/85p40pvrfl52zjda1vaqnlsa324m5d5h-stable-diffusion-cpp-master-982-0518b34-dev \
  /nix/store/m1lv05zbk0nmcs3r9m640h000bi8q19m-stable-diffusion-cpp-master-982-0518b34-dev \
  /nix/store/4skjrxh4jda2gss71bkg50c6ga8nzil5-stable-diffusion-cpp-master-982-0518b34
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0n1hcxji6kawj1gl8lg8fxldpykcrdzj-stable-diffusion-cpp-master-982-0518b34 \
  /nix/store/9wyr1r8767gys3inxzd2xvadchbf2lkd-stable-diffusion-cpp-master-982-0518b34-dev \
  /nix/store/ivhgcmqdg6lbpk9m91mhmgkdwgqib4yl-stable-diffusion-cpp-master-982-0518b34 \
  /nix/store/j2fnsp6nmyzssr5syldvq2agmczwxk3p-stable-diffusion-cpp-master-982-0518b34-dev
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- stable-diffusion-cpp
- stable-diffusion-cpp-cuda
- stable-diffusion-cpp-vulkan
- stable-diffusion-cpp-rocm

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- stable-diffusion-cpp
- stable-diffusion-cpp-cuda
- stable-diffusion-cpp-vulkan

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- stable-diffusion-cpp
- stable-diffusion-cpp-vulkan
