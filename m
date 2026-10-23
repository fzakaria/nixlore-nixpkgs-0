From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.airthings-cloud: 0.3.0 -> 0.3.1
Date: Fri, 23 Oct 2026 22:25:25 +0000
Message-ID: <577532.c6375952188@nixpkgs.nixlore.dev>
In-Reply-To: <577532@nixpkgs.nixlore.dev>
References: <577532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577532#issuecomment-6375952188
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577532`
Commit: [`1621add2f1aca297e12980fef76be906c6af80a9`](https://github.com/NixOS/nixpkgs/commit/1621add2f1aca297e12980fef76be906c6af80a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1621add2f1aca297e12980fef76be906c6af80a9..pull/577532/head))
Merge: [`626ec1991d1f02f148d4ed1c837f35142b0a42b8`](https://github.com/NixOS/nixpkgs/commit/626ec1991d1f02f148d4ed1c837f35142b0a42b8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40032755158/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jg2mcw0c1j5sp1bvjjc2dx2w3jm8fcrc-python3.13-airthings-cloud-0.3.1 \
  /nix/store/9bw2c51ijp8k4szvpy3jnh6ywdghv123-homeassistant-test-airthings-2026.10.2 \
  /nix/store/d31qgdxcy9nji5cx39nmp72sbdvwr3sj-python3.14-airthings-cloud-0.3.1 \
  /nix/store/a8bbv87ih7jv7wdcn1dgyy2m9jldnxd6-python3.14-airthings-cloud-0.3.1-dist \
  /nix/store/any79x599kbimh2kjv45cykdzdk9bidb-python3.13-airthings-cloud-0.3.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fb98gs3ffhi5cj5cddd0rch61p37gf6y-python3.13-airthings-cloud-0.3.1 \
  /nix/store/x4w1a8vk6hwxskgknfmvk6yca6lvyg2n-python3.14-airthings-cloud-0.3.1-dist \
  /nix/store/chz3rhl4cz9djvf3n8zsh7vd8fb1hx33-python3.13-airthings-cloud-0.3.1-dist \
  /nix/store/cgyy5zh3nhqd3rqcy6qmjnmp4982pjh0-homeassistant-test-airthings-2026.10.2 \
  /nix/store/z07asii505h7wld66r30br3133sikv8f-python3.14-airthings-cloud-0.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5dpqws02jjaxy9nlxcnz4m2398rw4p31-python3.14-airthings-cloud-0.3.1-dist \
  /nix/store/qxy35wd1h6ba57n6xyna5aq756vbijr5-python3.13-airthings-cloud-0.3.1 \
  /nix/store/v79xs298ial04xz28rzp8y622gfb405z-python3.14-airthings-cloud-0.3.1 \
  /nix/store/mjsvc6l29pl6c0bd7j032cfmjrj5c1l1-python3.13-airthings-cloud-0.3.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.airthings-cloud
- python314Packages.airthings-cloud
- tests.home-assistant-components.airthings

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.airthings-cloud
- python313Packages.airthings-cloud
- tests.home-assistant-components.airthings

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.airthings-cloud
- python314Packages.airthings-cloud
