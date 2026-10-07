From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bidsschematools: 1.2.7 -> 2.0.0
Date: Wed, 07 Oct 2026 08:42:06 +0000
Message-ID: <570332.c6034283050@nixpkgs.nixlore.dev>
In-Reply-To: <570332@nixpkgs.nixlore.dev>
References: <570332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570332#issuecomment-6034283050
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 570332`
Commit: [`c5c08c696326c96a21cc19b6bf8b64cb1d9d7ae2`](https://github.com/NixOS/nixpkgs/commit/c5c08c696326c96a21cc19b6bf8b64cb1d9d7ae2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c5c08c696326c96a21cc19b6bf8b64cb1d9d7ae2..pull/570332/head))
Merge: [`054f7708035c857cd4c6f4db4f14461c45bbf3ef`](https://github.com/NixOS/nixpkgs/commit/054f7708035c857cd4c6f4db4f14461c45bbf3ef)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/37594080449/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/8wmgjk0hkc5pnrlhz9vdjfs9gsy401r9-python3.14-niworkflows-1.14.4 \
  /nix/store/mfvck1ncaki4pb1iqx9ks9wixdzzw9zy-python3.14-templateflow-25.1.2 \
  /nix/store/w9jihp7q1w7yssi5dbv388gzhzcgx0z3-python3.13-pybids-0.21.0-dist \
  /nix/store/3b3pybanhal5lyrnsc8za7g2m5402499-python3.13-bids-validator-1.14.7.post0-dist \
  /nix/store/rr09asgcqpi99xshg6a4kbg83iah3p72-python3.14-templateflow-25.1.2-dist \
  /nix/store/fgivbac2fdxk0ldmzm6zcy979f7vji4r-python3.14-bidsschematools-2.0.0 \
  /nix/store/rzr42k0vxs3r5lbmabk2cmyhmvkxixqq-python3.13-bids-validator-1.14.7.post0 \
  /nix/store/9dg9lxh8drdslgfvvzd67mklxi816x1i-python3.14-niworkflows-1.14.4-dist \
  /nix/store/4fjh3ariyk0zy0is68w7f0yrznq6bj7g-python3.13-bidsschematools-2.0.0 \
  /nix/store/sd1il9jayha438q6d4ak70lmagw562wp-python3.14-bidsschematools-2.0.0-dist \
  /nix/store/4s91akn8krm2vrxdxclla88mpvk6vfqg-python3.13-niworkflows-1.14.4 \
  /nix/store/hi33xpmqjw8j85jc6ddqspn8agpdmrsw-python3.14-bids-validator-1.14.7.post0-dist \
  /nix/store/glazamjfk1np7c1y7dj3givmiqa3b4rg-python3.13-templateflow-25.1.2-dist \
  /nix/store/2snr1v4n5ggiz1gw9m6b9kpqpwj4z7id-python3.14-pybids-0.21.0 \
  /nix/store/n6nsy36yqnj3hginhjj0mq3945kswvi9-python3.14-bids-validator-1.14.7.post0 \
  /nix/store/qaxj3f76aiv46axzdzgdfi15ypz4mrxl-python3.13-templateflow-25.1.2 \
  /nix/store/i1i0qgqjn7xgpx883nq8n6nzbxdr92ff-python3.14-pybids-0.21.0-dist \
  /nix/store/qbn6xrkxr1qqifps06b59jcf26zlixpz-python3.13-pybids-0.21.0 \
  /nix/store/dwdji1127paagjc4x8fprpjlar26k8ax-python3.13-bidsschematools-2.0.0-dist \
  /nix/store/39zmx8sx7famf8paqncv4zflasv4chs3-python3.13-niworkflows-1.14.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/fbzn8pq2vqqw44grg3mjc8m3h4r7xw52-python3.14-templateflow-25.1.2-dist \
  /nix/store/5wal4q6y2af768bavgf1n4bpn69a3s3p-python3.14-niworkflows-1.14.4 \
  /nix/store/w2c41h9f2bpdgb8qhcrgd0jwnfkbyl3d-python3.13-niworkflows-1.14.4-dist \
  /nix/store/lyj2p63zygbflzbjx5cyiy6ygkdn5h98-python3.13-bids-validator-1.14.7.post0-dist \
  /nix/store/83acl7mi9clw7s66rwxp36pi64qkfyfy-python3.13-niworkflows-1.14.4 \
  /nix/store/30b3m39qilrp6lgi6fnilz7j6cyv6kws-python3.14-templateflow-25.1.2 \
  /nix/store/qzwj8s54x6hfp3vj3mbmy1w2161vmkq0-python3.13-pybids-0.21.0 \
  /nix/store/8v8n42bpf3ly78dm8xf5y9z9ky1br68f-python3.14-niworkflows-1.14.4-dist \
  /nix/store/m0aflrayixw24jdrx86w7xpnzsgyvry0-python3.13-bidsschematools-2.0.0-dist \
  /nix/store/fgq9jp4xqnvcgmzkraazx4z7rdc4hy0p-python3.14-bidsschematools-2.0.0 \
  /nix/store/qqp0njmzg8n8qmhqpf340lzhhcjrh4y7-python3.14-pybids-0.21.0 \
  /nix/store/j30ylw8m6qlilrpqlv10lmirz8jligmh-python3.13-templateflow-25.1.2-dist \
  /nix/store/kgdnhb2dndw8hnj5c80bhzfx6bsiqqby-python3.13-templateflow-25.1.2 \
  /nix/store/p2646ky93pwa7mnv3cfxngdksn21wvv4-python3.14-pybids-0.21.0-dist \
  /nix/store/k1jq34iw20irgnlmrlri1g5xfl7a32bb-python3.13-bidsschematools-2.0.0 \
  /nix/store/q88fd5klskyjrww0q22jz5kzx4vikhbw-python3.14-bidsschematools-2.0.0-dist \
  /nix/store/4rwgjv30pxnz4l8z62kcki1w85clhiyl-python3.13-pybids-0.21.0-dist \
  /nix/store/51nsh75fg7bp8b18gdmgi4q1aj2caw2n-python3.14-bids-validator-1.14.7.post0 \
  /nix/store/k45jarbv2iir6k5rz1djk92xf05rnzpd-python3.14-bids-validator-1.14.7.post0-dist \
  /nix/store/6z534svmrmca6qk9aimv3rbqla97chiz-python3.13-bids-validator-1.14.7.post0
```
---
### `x86_64-linux`
:white_check_mark: 10 packages built:

- python313Packages.bidsschematools
- python313Packages.bids-validator
- python313Packages.pybids
- python313Packages.templateflow
- python314Packages.bidsschematools
- python314Packages.bids-validator
- python314Packages.pybids
- python314Packages.templateflow
- python313Packages.niworkflows
- python314Packages.niworkflows

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 10 packages built:

- python313Packages.bids-validator
- python313Packages.bidsschematools
- python313Packages.niworkflows
- python313Packages.pybids
- python313Packages.templateflow
- python314Packages.bids-validator
- python314Packages.bidsschematools
- python314Packages.niworkflows
- python314Packages.pybids
- python314Packages.templateflow
