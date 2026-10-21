From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-lasuite: 0.0.29 -> 0.0.30
Date: Wed, 21 Oct 2026 12:29:17 +0000
Message-ID: <569397.c6315916221@nixpkgs.nixlore.dev>
In-Reply-To: <569397@nixpkgs.nixlore.dev>
References: <569397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569397#issuecomment-6315916221
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569397`
Commit: [`f86b1c334601f9334e1166d645fc8c0a650d0929`](https://github.com/NixOS/nixpkgs/commit/f86b1c334601f9334e1166d645fc8c0a650d0929) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f86b1c334601f9334e1166d645fc8c0a650d0929..pull/569397/head))
Merge: [`b3c2453995d479fc460cd4e7fe05f466d684a032`](https://github.com/NixOS/nixpkgs/commit/b3c2453995d479fc460cd4e7fe05f466d684a032)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39598863376/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fm4jcsarw6g5j3p0a5fdhpma7d9dgz16-lasuite-meet-1.35.0-dist \
  /nix/store/95pa023j3rvhic3b00pzjcf61h0a68a0-python3.14-django-lasuite-0.0.30-dist \
  /nix/store/zx241j5i1mj1py721cmcrnmvrrgvifng-lasuite-drive-0.19.0-dist \
  /nix/store/1lhw98b9bd13vjh41fylzwbfm2ijp0nn-python3.13-django-lasuite-0.0.30-dist \
  /nix/store/65wgshyg1ikri3fljk0sa8rjyqlnzvmw-lasuite-drive-0.19.0 \
  /nix/store/lp5s4g9vh9mk5y1c7vsi8dc432cp91bb-lasuite-docs-5.7.0-dist \
  /nix/store/ngjyy6c4yf2mxnzxn1qdchgajcg422qp-python3.14-django-lasuite-0.0.30 \
  /nix/store/s17s081s3lsllgzrhswd12lvid59qg90-python3.13-django-lasuite-0.0.30 \
  /nix/store/mgn7fqq2rv9gf1b1p1v2f8jsh8ba5j27-lasuite-docs-5.7.0 \
  /nix/store/9l1bh7hga8dz52404d6h6jx0kiwd1q07-lasuite-meet-1.35.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jx2zg592wqvk97a1p62j6apqp6bg0p3r-python3.13-django-lasuite-0.0.30-dist \
  /nix/store/fdpybcdx6nhfgca3vc3syr26v0c4d35d-python3.13-django-lasuite-0.0.30 \
  /nix/store/8xbbfsibsnydcvg6ahlzaj06wdshppvv-lasuite-docs-5.7.0 \
  /nix/store/l8xmng15miziyym0d3l6fhcvicn9i2rq-python3.14-django-lasuite-0.0.30 \
  /nix/store/h3zh4cnhzzpsv9k5c94yargp0abk2j7y-lasuite-docs-5.7.0-dist \
  /nix/store/fb9h71cf8p9kh7ibxnjpbs5kd72rvnnj-lasuite-drive-0.19.0 \
  /nix/store/3wi0c65kgghpkp8xv7k4kapgwribq9ka-lasuite-drive-0.19.0-dist \
  /nix/store/b1w51w3rr4fi35dmys7n4p2lmfvws28n-lasuite-meet-1.35.0 \
  /nix/store/jvjh7nb17ki2c9sm4sfm1qq3lbwfgck6-lasuite-meet-1.35.0-dist \
  /nix/store/68n8inshvv4hig3si9rpahnw6c13cv88-python3.14-django-lasuite-0.0.30-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- lasuite-meet
- lasuite-drive
- lasuite-docs
- python314Packages.django-lasuite
- python313Packages.django-lasuite

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- lasuite-meet
- lasuite-docs
- lasuite-drive
- python314Packages.django-lasuite
- python313Packages.django-lasuite

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
