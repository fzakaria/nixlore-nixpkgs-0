From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-loki: 3.7.8 -> 3.7.9
Date: Sun, 25 Oct 2026 00:13:36 +0000
Message-ID: <577558.c6391282381@nixpkgs.nixlore.dev>
In-Reply-To: <577558@nixpkgs.nixlore.dev>
References: <577558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577558#issuecomment-6391282381
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577558`
Commit: [`028a924adc87353cf8b046be8bf7b9748e7d3704`](https://github.com/NixOS/nixpkgs/commit/028a924adc87353cf8b046be8bf7b9748e7d3704) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/028a924adc87353cf8b046be8bf7b9748e7d3704..pull/577558/head))
Merge: [`0db4a8972e18570bda39aa34b303b7ef33904157`](https://github.com/NixOS/nixpkgs/commit/0db4a8972e18570bda39aa34b303b7ef33904157)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40144995879/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mhvpnn1d2vf2m0v47738m7bhaq7jjg7q-grafana-loki-3.7.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d8f47zyl6z0sliyv25ky42hif6pyyc7a-grafana-loki-3.7.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rnvkd9p9i65v7rmkiig05kkkz5djym3y-grafana-loki-3.7.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grafana-loki

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grafana-loki

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grafana-loki
