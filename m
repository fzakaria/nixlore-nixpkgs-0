From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iroh-doctor: init at 0.101.0
Date: Tue, 20 Oct 2026 00:54:27 +0000
Message-ID: <443876.c6280755310@nixpkgs.nixlore.dev>
In-Reply-To: <443876@nixpkgs.nixlore.dev>
References: <443876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443876#issuecomment-6280755310
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 443876`
Commit: [`9ab6c12726cb9f491362f7e82d2a2a19e36e8607`](https://github.com/NixOS/nixpkgs/commit/9ab6c12726cb9f491362f7e82d2a2a19e36e8607) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ab6c12726cb9f491362f7e82d2a2a19e36e8607..pull/443876/head))
Merge: [`3454d2773325466a6b380ce13214765531e45a56`](https://github.com/NixOS/nixpkgs/commit/3454d2773325466a6b380ce13214765531e45a56)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39348899627/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/41klwbpl8i0m445l7jdv45mg8hnr9rm1-iroh-doctor-0.101.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sy2qqwnx2b42vwpafyhw43qzbwq43r8b-iroh-doctor-0.101.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hy8p2051v97ninllhn30jplv033wrnjl-iroh-doctor-0.101.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- iroh-doctor

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- iroh-doctor

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- iroh-doctor
