From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat-native: 2.0.16 -> 2.0.17
Date: Fri, 06 Nov 2026 01:36:23 +0000
Message-ID: <583686.c6674416023@nixpkgs.nixlore.dev>
In-Reply-To: <583686@nixpkgs.nixlore.dev>
References: <583686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583686#issuecomment-6674416023
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583686`
Commit: [`76781a3e82773ee309b551acc74fcaed9c375839`](https://github.com/NixOS/nixpkgs/commit/76781a3e82773ee309b551acc74fcaed9c375839) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/76781a3e82773ee309b551acc74fcaed9c375839..pull/583686/head))
Merge: [`f6fd09c1e3cdc1625b1f67ed34c985fa067f56ed`](https://github.com/NixOS/nixpkgs/commit/f6fd09c1e3cdc1625b1f67ed34c985fa067f56ed)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42144388403/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sn2w4khj7ig29qn8r0zcy94alf1h9zd5-tomcat-native-2.0.17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n307psaslfq33zgqpfgdljsj8rpszk4j-tomcat-native-2.0.17
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bk0sn3c7f0ycqlrhbjrdhkkx3xn7lah7-tomcat-native-2.0.17
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tomcat-native

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tomcat-native

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tomcat-native
