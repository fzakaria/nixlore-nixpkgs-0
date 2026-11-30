From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monkeys-audio: 13.47 -> 13.50
Date: Mon, 30 Nov 2026 13:52:31 +0000
Message-ID: <595560.c7280495972@nixpkgs.nixlore.dev>
In-Reply-To: <595560@nixpkgs.nixlore.dev>
References: <595560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595560#issuecomment-7280495972
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595560`
Commit: [`5a62882a7f8b7f8ca705a7e260d05b7dd2c7cfc5`](https://github.com/NixOS/nixpkgs/commit/5a62882a7f8b7f8ca705a7e260d05b7dd2c7cfc5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a62882a7f8b7f8ca705a7e260d05b7dd2c7cfc5..pull/595560/head))
Merge: [`6acaeebd535092942bcbfc2bb014b819df694f29`](https://github.com/NixOS/nixpkgs/commit/6acaeebd535092942bcbfc2bb014b819df694f29)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46431120336/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d49y1ywr4jgssvdb0986b89m9jpgncrd-monkeys-audio-13.50 \
  /nix/store/snyya83m6v3c7fy4qxqs1i7n05m8lnw3-perl5.42.3-slimserver-9.1.1 \
  /nix/store/aqwd8b7jwi47mx1dhlmm8ggz1g07cibn-flacon-13.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m2m11c8zij3bkja30acyw1bd38ypm3gc-perl5.42.3-slimserver-9.1.1 \
  /nix/store/qb4q4y37zy995jmf1bwsyva469q9jy8v-monkeys-audio-13.50 \
  /nix/store/rgprxw0m1mf72dkvn8fblwbzrwgjri7b-flacon-13.0.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dfngd8kis0615znllri54w6hbxiawxxb-monkeys-audio-13.50
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- monkeys-audio
- slimserver
- flacon

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- monkeys-audio
- slimserver
- flacon

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- monkeys-audio
