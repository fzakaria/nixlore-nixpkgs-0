From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylsp-mypy: 0.8.0 -> 0.8.2
Date: Tue, 20 Oct 2026 06:47:03 +0000
Message-ID: <574269.c6285125389@nixpkgs.nixlore.dev>
In-Reply-To: <574269@nixpkgs.nixlore.dev>
References: <574269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574269#issuecomment-6285125389
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574269`
Commit: [`19bcd2276e2d3249025563b0f20cc62860065859`](https://github.com/NixOS/nixpkgs/commit/19bcd2276e2d3249025563b0f20cc62860065859) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/19bcd2276e2d3249025563b0f20cc62860065859..pull/574269/head))
Merge: [`6fa1412e1402afda8bee0641f322a548b1981523`](https://github.com/NixOS/nixpkgs/commit/6fa1412e1402afda8bee0641f322a548b1981523)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39380820642/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ckvri4fw6zza8k80rcpkz9g1pbwhia7d-python3.13-pylsp-mypy-0.8.2-dist \
  /nix/store/vf1sx73ys9wkvdb93pry8gl9x5vzcsws-python3.13-pylsp-mypy-0.8.2 \
  /nix/store/icd2ab3382zfllpgd4i71ylkswkmqx7g-python3.14-pylsp-mypy-0.8.2-dist \
  /nix/store/9i3djr403kab4fra65z2pjvaaip9xarx-python3.14-pylsp-mypy-0.8.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5dzma8rp7nbzr9izj9k3g9hsngkjfjwr-python3.14-pylsp-mypy-0.8.2-dist \
  /nix/store/lv4p33hn3dvq0lld7nydzz6czg70wlfv-python3.13-pylsp-mypy-0.8.2 \
  /nix/store/fyp33mcfy85xbyni9x6wwfsz3r9h8ik4-python3.14-pylsp-mypy-0.8.2 \
  /nix/store/4ylw9lpp00ysd1kw9f7svi8cg3pg4g4r-python3.13-pylsp-mypy-0.8.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0pz5wv6clkn5s42gmd54imqizidkqhhd-python3.14-pylsp-mypy-0.8.2 \
  /nix/store/y8if5kz4hm2daqbpa9625nxj02a8ifw3-python3.14-pylsp-mypy-0.8.2-dist \
  /nix/store/0sicvnhys0k688xijjmhwzrx11zssavy-python3.13-pylsp-mypy-0.8.2-dist \
  /nix/store/phdp3p54593pn9p3hwx48znf8zsm8q2a-python3.13-pylsp-mypy-0.8.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pylsp-mypy
- python313Packages.pylsp-mypy

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.pylsp-mypy
- python314Packages.pylsp-mypy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pylsp-mypy
- python314Packages.pylsp-mypy
