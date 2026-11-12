From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bump-my-version: 1.7.0 -> 1.8.1
Date: Thu, 12 Nov 2026 15:53:16 +0000
Message-ID: <587077.c6828504222@nixpkgs.nixlore.dev>
In-Reply-To: <587077@nixpkgs.nixlore.dev>
References: <587077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587077#issuecomment-6828504222
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587077`
Commit: [`c43c947eac36e61086ec0701c1f77262587bf53e`](https://github.com/NixOS/nixpkgs/commit/c43c947eac36e61086ec0701c1f77262587bf53e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c43c947eac36e61086ec0701c1f77262587bf53e..pull/587077/head))
Merge: [`eead3a182bbfc7376238eeb32d2e2c4a68b81fc0`](https://github.com/NixOS/nixpkgs/commit/eead3a182bbfc7376238eeb32d2e2c4a68b81fc0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43249740405/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bljk4hqiims1b324wsy0357jsa3gl7vs-python3.14-bump-my-version-1.8.1 \
  /nix/store/5dwq6p6m5s1arbrck0dzkfjwdgq8sjjv-python3.13-bump-my-version-1.8.1 \
  /nix/store/gxwd1rixagfcb90flgf0ikhcrsq9n3yx-python3.14-bump-my-version-1.8.1-dist \
  /nix/store/45xz9gz17bsxsday8w2svhbp3g1bwhwa-python3.14-bump-my-version-1.8.1-dist \
  /nix/store/b5dsscxlh2z32g664rriyg41aj9h3gv4-python3.13-bump-my-version-1.8.1-dist \
  /nix/store/6c1yd5xl1m4vdhswyrn5syaj3524dz7j-python3.14-bump-my-version-1.8.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ixp4j04gpd457ik03bchkbj1rc4fwfd3-python3.14-bump-my-version-1.8.1 \
  /nix/store/srafk94ylyrp8ybllq8rs3z6hf4lwb9i-python3.14-bump-my-version-1.8.1-dist \
  /nix/store/hq0qa7gxc3kb25n59ydx61fn53343dy8-python3.13-bump-my-version-1.8.1 \
  /nix/store/ng6mvdanpjiy47rvicnzxj81gks4320l-python3.13-bump-my-version-1.8.1-dist \
  /nix/store/3fb2lywbm987iqra9v0f44jfz8z4mxia-python3.14-bump-my-version-1.8.1 \
  /nix/store/fdyg6r3jnx7s4jk2bc2lf9b4l6xldzd2-python3.14-bump-my-version-1.8.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7l7qxaf5qr5w4f84n0rwzs3pdsjvjsfk-python3.13-bump-my-version-1.8.1-dist \
  /nix/store/cmgr3dcrir3bd6pixdap5p2kq5gh8kj9-python3.14-bump-my-version-1.8.1 \
  /nix/store/b1yvy5hp8mbaz7ldhhgj2a5hvxmy3lvm-python3.13-bump-my-version-1.8.1 \
  /nix/store/2b284my7w522b8dfkb8y08l4aiwpn55b-python3.14-bump-my-version-1.8.1-dist \
  /nix/store/0xg44y4lwn8x0ys0z8m7r3imlz5wk8lb-python3.14-bump-my-version-1.8.1 \
  /nix/store/xkg9c7ahv8k20cqw95brdfvvvwm7z91b-python3.14-bump-my-version-1.8.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.bump-my-version
- bump-my-version
- python314Packages.bump-my-version

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.bump-my-version
- bump-my-version
- python313Packages.bump-my-version

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- bump-my-version
- python313Packages.bump-my-version
- python314Packages.bump-my-version
