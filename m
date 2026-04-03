From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulumi: 3.192.0 -> 3.229.0
Date: Fri, 03 Apr 2026 04:19:50 +0000
Message-ID: <506078.c4181792865@nixpkgs.nixlore.dev>
In-Reply-To: <506078@nixpkgs.nixlore.dev>
References: <506078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506078#issuecomment-4181792865
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506078`
Commit: [`467e1e1bc3445f8124c3c94493f663be7a9847b5`](https://github.com/NixOS/nixpkgs/commit/467e1e1bc3445f8124c3c94493f663be7a9847b5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/467e1e1bc3445f8124c3c94493f663be7a9847b5..pull/506078/head))
Merge: [`12a54918c1df6d8e59144972ac6f3954e8a430b0`](https://github.com/NixOS/nixpkgs/commit/12a54918c1df6d8e59144972ac6f3954e8a430b0)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/23933235424

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506078-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/p9jb57qx8vw82mzhm7jq6i91bl2ycvjb-pulumi-3.229.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506078-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/brdnwa1abnyphjzm683gqqkp8cd776zq-pulumi-3.229.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506078-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/gi0i88mhqpdc09p914l5krvpkf7qqgh1-pulumi-3.229.0
```
---
### `x86_64-linux`

  :x: 29 packages failed to build:

- pulumiPackages.pulumi-go
- pulumiPackages.pulumi-nodejs
- pulumiPackages.pulumi-python
- python313Packages.pulumi
- python313Packages.pulumi-aws
- python313Packages.pulumi-aws-native
- python313Packages.pulumi-aws-native.dist
- python313Packages.pulumi-aws.dist
- python313Packages.pulumi-azure-native
- python313Packages.pulumi-azure-native.dist
- python313Packages.pulumi-command
- python313Packages.pulumi-command.dist
- python313Packages.pulumi-hcloud
- python313Packages.pulumi-hcloud.dist
- python313Packages.pulumi-kubernetes
- python313Packages.pulumi-kubernetes.dist
- python313Packages.pulumi-linode
- python313Packages.pulumi-linode.dist
- python313Packages.pulumi-random
- python313Packages.pulumi-random.dist
- python313Packages.pulumi.dev
- python313Packages.pulumi.dist
- python313Packages.pulumiverse-talos
- python313Packages.pulumiverse-talos.dist
- python314Packages.pulumi
- python314Packages.pulumi-aws
- python314Packages.pulumi-aws.dist
- python314Packages.pulumi.dev
- python314Packages.pulumi.dist

  :white_check_mark: 1 package built:

- pulumi

---
### `aarch64-linux`

  :x: 29 packages failed to build:

- pulumiPackages.pulumi-go
- pulumiPackages.pulumi-nodejs
- pulumiPackages.pulumi-python
- python313Packages.pulumi
- python313Packages.pulumi-aws
- python313Packages.pulumi-aws-native
- python313Packages.pulumi-aws-native.dist
- python313Packages.pulumi-aws.dist
- python313Packages.pulumi-azure-native
- python313Packages.pulumi-azure-native.dist
- python313Packages.pulumi-command
- python313Packages.pulumi-command.dist
- python313Packages.pulumi-hcloud
- python313Packages.pulumi-hcloud.dist
- python313Packages.pulumi-kubernetes
- python313Packages.pulumi-kubernetes.dist
- python313Packages.pulumi-linode
- python313Packages.pulumi-linode.dist
- python313Packages.pulumi-random
- python313Packages.pulumi-random.dist
- python313Packages.pulumi.dev
- python313Packages.pulumi.dist
- python313Packages.pulumiverse-talos
- python313Packages.pulumiverse-talos.dist
- python314Packages.pulumi
- python314Packages.pulumi-aws
- python314Packages.pulumi-aws.dist
- python314Packages.pulumi.dev
- python314Packages.pulumi.dist

  :white_check_mark: 1 package built:

- pulumi

---
### `aarch64-darwin` (sandbox = true)

  :x: 29 packages failed to build:

- pulumiPackages.pulumi-go
- pulumiPackages.pulumi-nodejs
- pulumiPackages.pulumi-python
- python313Packages.pulumi
- python313Packages.pulumi-aws
- python313Packages.pulumi-aws-native
- python313Packages.pulumi-aws-native.dist
- python313Packages.pulumi-aws.dist
- python313Packages.pulumi-azure-native
- python313Packages.pulumi-azure-native.dist
- python313Packages.pulumi-command
- python313Packages.pulumi-command.dist
- python313Packages.pulumi-hcloud
- python313Packages.pulumi-hcloud.dist
- python313Packages.pulumi-kubernetes
- python313Packages.pulumi-kubernetes.dist
- python313Packages.pulumi-linode
- python313Packages.pulumi-linode.dist
- python313Packages.pulumi-random
- python313Packages.pulumi-random.dist
- python313Packages.pulumi.dev
- python313Packages.pulumi.dist
- python313Packages.pulumiverse-talos
- python313Packages.pulumiverse-talos.dist
- python314Packages.pulumi
- python314Packages.pulumi-aws
- python314Packages.pulumi-aws.dist
- python314Packages.pulumi.dev
- python314Packages.pulumi.dist

  :white_check_mark: 1 package built:

- pulumi
