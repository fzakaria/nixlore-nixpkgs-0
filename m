From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exegol: 6.0.1 -> 6.0.2
Date: Mon, 19 Oct 2026 10:35:16 +0000
Message-ID: <575844.c6265233871@nixpkgs.nixlore.dev>
In-Reply-To: <575844@nixpkgs.nixlore.dev>
References: <575844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575844#issuecomment-6265233871
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575844`
Commit: [`5edff281a938be6107ae41b5428e0139e5373107`](https://github.com/NixOS/nixpkgs/commit/5edff281a938be6107ae41b5428e0139e5373107) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5edff281a938be6107ae41b5428e0139e5373107..pull/575844/head))
Merge: [`6da99a1eb2dc0b73fe9ade1e341df0a97e105bbe`](https://github.com/NixOS/nixpkgs/commit/6da99a1eb2dc0b73fe9ade1e341df0a97e105bbe)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39231082663/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jaak2p0n4mlssilb2km2v9ykhbgi4ax7-exegol-6.0.2 \
  /nix/store/rs5g5y84f39agcvw5s8j79g9kww7yi0q-exegol-6.0.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v5nbr78f3qz12lakwww9yhxzm3jqs673-exegol-6.0.2-dist \
  /nix/store/h46pf91sd6nmll7j0zvpsksdbfz9lqxg-exegol-6.0.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9il18b4q0ml565wiwafqrq6iy51fay4q-exegol-6.0.2-dist \
  /nix/store/vmxxf7b760cd0dhxbqr2q49wi38m1yzx-exegol-6.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- exegol

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- exegol

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- exegol
