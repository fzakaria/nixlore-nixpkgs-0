From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harbor-cli: 0.0.27 -> 0.0.28
Date: Fri, 27 Nov 2026 04:33:48 +0000
Message-ID: <593780.c7209899709@nixpkgs.nixlore.dev>
In-Reply-To: <593780@nixpkgs.nixlore.dev>
References: <593780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593780#issuecomment-7209899709
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593780`
Commit: [`0fa985275b7f0bccfe0767935507d76eccee7016`](https://github.com/NixOS/nixpkgs/commit/0fa985275b7f0bccfe0767935507d76eccee7016) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0fa985275b7f0bccfe0767935507d76eccee7016..pull/593780/head))
Merge: [`cfcfa32fa5d6ba50db823060bbc9010042fe17ca`](https://github.com/NixOS/nixpkgs/commit/cfcfa32fa5d6ba50db823060bbc9010042fe17ca)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45939992684/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wnpfig3zk5zg3gkbl6cg45pqgrznn6kd-harbor-cli-0.0.28
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rvkqwz4vbc1dixqflpc24dklydk8wg17-harbor-cli-0.0.28
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i4bffdhm63x0cdg8pg5wwlvk5pbigxf0-harbor-cli-0.0.28
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- harbor-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- harbor-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- harbor-cli
