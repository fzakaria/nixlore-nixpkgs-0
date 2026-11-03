From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs: 0.119.0 -> 0.119.2
Date: Tue, 03 Nov 2026 04:22:15 +0000
Message-ID: <582348.c6595384933@nixpkgs.nixlore.dev>
In-Reply-To: <582348@nixpkgs.nixlore.dev>
References: <582348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582348#issuecomment-6595384933
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582348`
Commit: [`07e54cc58f7ca41a1a7c8379ddd71518967a7f6d`](https://github.com/NixOS/nixpkgs/commit/07e54cc58f7ca41a1a7c8379ddd71518967a7f6d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/07e54cc58f7ca41a1a7c8379ddd71518967a7f6d..pull/582348/head))
Merge: [`14a25154d0bead0750aef15fa47a4e87527d3637`](https://github.com/NixOS/nixpkgs/commit/14a25154d0bead0750aef15fa47a4e87527d3637)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41577335817/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1bxx0wq0aqxyb2y1yq1n5s6jk8gvj1nh-nwjs-0.119.2 \
  /nix/store/7ibxbmvs0zym413sfzjhljpyxgh3kvdw-pinegrow-6.8 \
  /nix/store/hyfj7h1y1hr9z53cxs49mri2aivm3qyp-icestudio-1.0.0.PRw-20260821-unstable-2026-08-20 \
  /nix/store/ayn4lkw0spksm26655ji1si6s93q5j57-gridtracker-1.24.0922 \
  /nix/store/2dw7lqalh04sz44bpxl7lr83s0b1sd98-emuflight-configurator-0.4.3 \
  /nix/store/zczy97r8n8rpz3riqamqnj1mr3i9p2qg-betaflight-configurator-10.10.0 \
  /nix/store/iybyg64r3p5sfskbdh8drk7qrgbmdgy8-onlykey-5.5.0 \
  /nix/store/k5mnmrychrwrmh358jzv19rmdbqz0rr7-pinegrow-7.8 \
  /nix/store/drgv48hkgybjbj3ny70b94gwhif8ysn4-nwjs-0.119.2 \
  /nix/store/hc6hkn11bp7yih9r9wapp38yghma434n-piskel-0.15.2-SNAPSHOT-unstable-2026-04-09 \
  /nix/store/a7n5d1j8j5c6pbw4r0avgdr1pyp2xx8i-deezer-enhanced-1.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/skg7z4xlyk7hf0mgxaz884qhy545g5n4-onlykey-5.5.0 \
  /nix/store/8kr3isqx8rm36prbnq3217gsvmy6nahx-nwjs-0.119.2 \
  /nix/store/d2ia9a21lmzkbgdmbwpaw30xk5dzii8i-nwjs-0.119.2 \
  /nix/store/lzzhy8i9zw2rz1jjkzrxhay4bikqdj9c-emuflight-configurator-0.4.3 \
  /nix/store/36w3pyaxgs81sglm6bsc9dv0w1g6a7zg-gridtracker-1.24.0922 \
  /nix/store/h22nap495vf1gnll6wnw761fbmk3rl8j-piskel-0.15.2-SNAPSHOT-unstable-2026-04-09 \
  /nix/store/qxhwvpm8rmi1hx9p0v1xg3qy0nysqrmw-icestudio-1.0.0.PRw-20260821-unstable-2026-08-20 \
  /nix/store/g2941k161x3sflq8mv139p8hyq8gq67f-betaflight-configurator-10.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- deezer-enhanced
- gridtracker
- betaflight-configurator
- nwjs
- nwjs-sdk
- onlykey
- pinegrow
- pinegrow6
- piskel
- icestudio
- emuflight-configurator

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- gridtracker
- icestudio
- nwjs
- nwjs-sdk
- onlykey
- piskel
- emuflight-configurator
- betaflight-configurator
