From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.11] sops: 3.11.0 -> 3.12.1, update meta.changelog URL
Date: Tue, 24 Feb 2026 13:10:27 +0000
Message-ID: <493655.c3951695329@nixpkgs.nixlore.dev>
In-Reply-To: <493655@nixpkgs.nixlore.dev>
References: <493655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493655#issuecomment-3951695329
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493655`
Commit: [`e88ee810297ae5eed27dd52be5c212b1c8fe10b4`](https://github.com/NixOS/nixpkgs/commit/e88ee810297ae5eed27dd52be5c212b1c8fe10b4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e88ee810297ae5eed27dd52be5c212b1c8fe10b4..pull/493655/head))
Merge: [`6505b0c7b7ea6bb4fb735f592673e184afdfedd3`](https://github.com/NixOS/nixpkgs/commit/6505b0c7b7ea6bb4fb735f592673e184afdfedd3)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22352015077

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493655-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vfqv0fslpy5di565zp8v6v288d3qji5m-github-to-sops-2.0.0 \
  /nix/store/vrzg97537fr3hmgs4fg04fxybxzm3l1w-github-to-sops-2.0.0-dist \
  /nix/store/af976q9ds46wxb9d3ln24km6khipn577-helm-secrets-4.6.10 \
  /nix/store/mn841vlx3r90wi3lffjbjggcb5x0sp4g-sops-3.12.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493655-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ks725fb1sfpsz5pcxa2par4a6yv6vgwq-github-to-sops-2.0.0 \
  /nix/store/nhi0kzsxxr5j710mzix012yx3dyya7jk-github-to-sops-2.0.0-dist \
  /nix/store/4l0131q6icz5sfjdb79anivjg6jj0ysv-helm-secrets-4.6.10 \
  /nix/store/22z8yy6f2nibkhcwr7vp385rf94d3jyp-sops-3.12.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493655-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pr2kr0j5g2f3v1dx7dm7gzwbj7n4zdl4-github-to-sops-2.0.0 \
  /nix/store/s7gzn9rdiyzjfcc9a5a70jyynrirnfqq-github-to-sops-2.0.0-dist \
  /nix/store/8da7camgd4hkzny7kamkssl8m1pbyn73-helm-secrets-4.6.10 \
  /nix/store/vjyzfb2kbywlwkf7633rns69rabw2sal-sops-3.12.1
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- github-to-sops
- github-to-sops.dist
- kubernetes-helmPlugins.helm-secrets
- sops

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- github-to-sops
- github-to-sops.dist
- kubernetes-helmPlugins.helm-secrets
- sops

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- github-to-sops
- github-to-sops.dist
- kubernetes-helmPlugins.helm-secrets
- sops
