From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fnlfmt: 0.3.2 -> 0.4.0
Date: Tue, 20 Oct 2026 21:49:19 +0000
Message-ID: <572045.c6302393361@nixpkgs.nixlore.dev>
In-Reply-To: <572045@nixpkgs.nixlore.dev>
References: <572045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572045#issuecomment-6302393361
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572045`
Commit: [`4e9ad76b33b2cb39c90c43a0f9f7f4c8959e3933`](https://github.com/NixOS/nixpkgs/commit/4e9ad76b33b2cb39c90c43a0f9f7f4c8959e3933) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4e9ad76b33b2cb39c90c43a0f9f7f4c8959e3933..pull/572045/head))
Merge: [`055d6ff4c7dd65909a7fb51f972f439266bbfbdc`](https://github.com/NixOS/nixpkgs/commit/055d6ff4c7dd65909a7fb51f972f439266bbfbdc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39501492889/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mdv14smfzg700rdhj0pf4rixfhxyfqiw-fnlfmt-0.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wn76vnzjxg8ki35drswpb1nzkwkryacl-fnlfmt-0.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1h2kbb7rhwlp1jg1riz0h1gpslhs031s-fnlfmt-0.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fnlfmt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fnlfmt

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fnlfmt
