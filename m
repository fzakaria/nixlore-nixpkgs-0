From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird: 0.74.2 -> 0.74.3
Date: Fri, 10 Jul 2026 02:46:52 +0000
Message-ID: <540183.c4931505820@nixpkgs.nixlore.dev>
In-Reply-To: <540183@nixpkgs.nixlore.dev>
References: <540183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540183#issuecomment-4931505820
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 540183`
Commit: [`453bab7160fa7f81577fe997ef786fee58af42da`](https://github.com/NixOS/nixpkgs/commit/453bab7160fa7f81577fe997ef786fee58af42da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/453bab7160fa7f81577fe997ef786fee58af42da..pull/540183/head))
Merge: [`1b8a5d56021c7efe853429395d13b891d1610a44`](https://github.com/NixOS/nixpkgs/commit/1b8a5d56021c7efe853429395d13b891d1610a44)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/29065004303/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/k3wa51yb5bgb1fr1348zx6h77qsfj7sp-netbird-signal-0.74.3 \
  /nix/store/qnqm0by6yaq8h3d8sr6a3d2xmjn73l9z-netbird-client-0.74.3 \
  /nix/store/r1w2llqk7k0p4n0xx9j6220y6h27fg46-netbird-management-0.74.3 \
  /nix/store/ydxjp4wbf0xmff6q3ah6xzw2v38650y2-netbird-relay-0.74.3 \
  /nix/store/sw9lnbx572sv3cvcdnpy01mvny289q0s-netbird-upload-0.74.3 \
  /nix/store/smclpsxc9dvvmlm5jkm2hx8wg0yikmzq-netbird-proxy-0.74.3 \
  /nix/store/xzawpb3xrjq4lmpd2aam5sd0rgv121h6-netbird-ui-0.74.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/50iz42vcmrxxjqcw6640xhyv69iqq3r8-netbird-upload-0.74.3 \
  /nix/store/5vsd3pv626xxhgxm0xrf6skimm03x520-netbird-signal-0.74.3 \
  /nix/store/ml3ayybfdx01q3sjskdma6aqm90ym9l9-netbird-proxy-0.74.3 \
  /nix/store/1s85j4qj8g9ni18rs8gwmay48c9cb8af-netbird-ui-0.74.3 \
  /nix/store/pk10vfjbxkc7vgbmch0ikq6fnp0h80j1-netbird-relay-0.74.3 \
  /nix/store/q999lmc2h9jqfyvf5d0d2bjkzv7db5lj-netbird-client-0.74.3 \
  /nix/store/9kjs4f8rx80n1sn8q5sa9wlla114h4gf-netbird-management-0.74.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/81hsyzwfpmc50ks9nw0fz2s8zci3951n-netbird-management-0.74.3 \
  /nix/store/2n8bw62x6bmd80bry57l37vr8qn4rmc8-netbird-client-0.74.3 \
  /nix/store/n398mriv9gk50r87c3bi6h2n5fca1480-netbird-upload-0.74.3 \
  /nix/store/j064wk69wnnnwpvjn8xqdri3rvfbc4w9-netbird-proxy-0.74.3 \
  /nix/store/j93fbkv7ahq8xzx66xfqyss5bw9ymjr3-netbird-relay-0.74.3 \
  /nix/store/z18ivhd6l0qk4wpf878v39y6g6wsrkwn-netbird-signal-0.74.3
```
---
### `x86_64-linux`
:white_check_mark: 7 packages built:

- netbird
- netbird-management
- netbird-proxy
- netbird-relay
- netbird-signal
- netbird-ui
- netbird-upload

---
### `aarch64-linux`
:white_check_mark: 7 packages built:

- netbird
- netbird-management
- netbird-proxy
- netbird-relay
- netbird-signal
- netbird-ui
- netbird-upload

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package still failing to build (also failed on master):

- netbird-ui
:white_check_mark: 6 packages built:

- netbird
- netbird-management
- netbird-proxy
- netbird-relay
- netbird-signal
- netbird-upload
