From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.relay: 0.40.0 -> 0.61.0
Date: Fri, 30 Oct 2026 19:06:09 +0000
Message-ID: <562701.c6531288853@nixpkgs.nixlore.dev>
In-Reply-To: <562701@nixpkgs.nixlore.dev>
References: <562701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562701#issuecomment-6531288853
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 562701`
Commit: [`626a1129783c9710a4407d2de2899c3c66b463a9`](https://github.com/NixOS/nixpkgs/commit/626a1129783c9710a4407d2de2899c3c66b463a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/626a1129783c9710a4407d2de2899c3c66b463a9..pull/562701/head))
Merge: [`01521e1339a4d2327fb1dadb8c9e4d53162f1241`](https://github.com/NixOS/nixpkgs/commit/01521e1339a4d2327fb1dadb8c9e4d53162f1241)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41111101765/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b59hmpiynxvx9wwq6ilcvgligidl0ihn-relay-0.60.0 \
  /nix/store/wj0c7iimpn0xs88ar745jrc0cm4jr5h0-relay-0.60.0 \
  /nix/store/inxabr37v16plbsl9yql6z8pims2kx5z-relay-0.60.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b17qgs3ws1z5nrsmqy0gn9l0gnsdf037-relay-0.60.0 \
  /nix/store/f60r1p2kf5sa8wdh5is5v31acif3848j-relay-0.60.0 \
  /nix/store/5zsk6fypzy28qh7mz3r5kiif024gdggf-relay-0.60.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wynq6fnbini7w95am0335r7n2cgi5kpf-relay-0.60.0 \
  /nix/store/4z0arxkn2aprf0hxcd35csz4iwvcjavk-relay-0.60.0 \
  /nix/store/jscygnxz85qxffjk0db8d3rwb46k3mjq-relay-0.60.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- php83Extensions.relay
- phpExtensions.relay (php85Extensions.relay)
- php84Extensions.relay

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- php84Extensions.relay
- phpExtensions.relay (php85Extensions.relay)
- php83Extensions.relay

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- php83Extensions.relay
- php84Extensions.relay
- phpExtensions.relay (php85Extensions.relay)
