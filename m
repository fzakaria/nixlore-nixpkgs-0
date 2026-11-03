From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.control: 4.2.3 -> 4.3.0
Date: Tue, 03 Nov 2026 05:35:56 +0000
Message-ID: <582382.c6596321874@nixpkgs.nixlore.dev>
In-Reply-To: <582382@nixpkgs.nixlore.dev>
References: <582382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582382#issuecomment-6596321874
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582382`
Commit: [`4077619f7b494c75a55330efe4ee853adba767a5`](https://github.com/NixOS/nixpkgs/commit/4077619f7b494c75a55330efe4ee853adba767a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4077619f7b494c75a55330efe4ee853adba767a5..pull/582382/head))
Merge: [`03333386840ec0a59652a5c9ad4620b7303e7d61`](https://github.com/NixOS/nixpkgs/commit/03333386840ec0a59652a5c9ad4620b7303e7d61)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41583441960/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7hyrvii8hfvhylb8l520350rcpl310w1-octave-11.3.0-communications-1.2.7 \
  /nix/store/j6pvcfljfrcrafpf62cdv2kwhmhliql3-octave-11.3.0-signal-1.4.8 \
  /nix/store/5c4ysrs3d68m38wxz6i8wd2anc7cq9hh-octave-11.3.0-control-4.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fhfz70y3xfph2a8a2aizq8r2qvf0hp5d-octave-11.3.0-control-4.3.0 \
  /nix/store/hdan3wb509xla57wc5wzrylp2hfxwz0d-octave-11.3.0-communications-1.2.7 \
  /nix/store/jishrr4067gqcf6snh5ha4bas7jj1acc-octave-11.3.0-signal-1.4.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kl17v987pnn2sw2illk61cs8drxlj4y8-octave-11.3.0-control-4.3.0 \
  /nix/store/0nb7mf40szcp6blbhs028ww4rxyjihr6-octave-11.3.0-signal-1.4.8 \
  /nix/store/4np9vvn84b78hv2m9gw1yqjyqg3m1xx6-octave-11.3.0-communications-1.2.7
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- octavePackages.control
- octavePackages.signal
- octavePackages.communications

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- octavePackages.control
- octavePackages.signal
- octavePackages.communications

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- octavePackages.communications
- octavePackages.control
- octavePackages.signal
