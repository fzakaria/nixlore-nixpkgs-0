From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_openafs:_1.8.13.2_=E2=86=92_1.8.14?=
Date: Thu, 27 Nov 2025 04:52:27 +0000
Message-ID: <464759.r3513542485@nixpkgs.nixlore.dev>
In-Reply-To: <464759@nixpkgs.nixlore.dev>
References: <464759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464759#pullrequestreview-3513542485
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hashes checked.
```console
[shamrock@nixos-202503:~/Projects/NixOS/nixpkgs]$ nix-prefetch --expr '{ sha256 }: (builtins.elemAt (builtins.getFlake "github:NixOS/nixpkgs/refs/pull/464759/head").legacyPackages.${builtins.currentSystem}.linuxPackages.openafs.patches 0).overrideAttrs { outputHash = sha256; }' --option extra-experimental-features flakes
The fetcher will be called as follows:
> <unnamed> {
>   sha256 = "sha256:0000000000000000000000000000000000000000000000000000";
> }

sha256-RkIAdXMvelnWs4YB3OMj6AIQlUbSqdKJpwc6wiSZzrM=

[shamrock@nixos-202503:~/Projects/NixOS/nixpkgs]$ nix-prefetch --expr '{ sha256 }: (builtins.elemAt (builtins.getFlake "github:NixOS/nixpkgs/refs/pull/464759/head").legacyPackages.${builtins.currentSystem}.linuxPackages.openafs.patches 1).overrideAttrs { outputHash = sha256; }' --option extra-experimental-features flakes
The fetcher will be called as follows:
> <unnamed> {
>   sha256 = "sha256:0000000000000000000000000000000000000000000000000000";
> }

sha256-fDtX3NhWIWupTArEauCM2rEaO3l8jWBVC5mAMil2+nU=

[shamrock@nixos-202503:~/Projects/NixOS/nixpkgs]$ nix-prefetch --expr '{ sha256 }: (builtins.elemAt (builtins.getFlake "github:NixOS/nixpkgs/refs/pull/464759/head").legacyPackages.${builtins.currentSystem}.linuxPackages.openafs.patches 2).overrideAttrs { outputHash = sha256; }' --option extra-experimental-features flakes
The fetcher will be called as follows:
> <unnamed> {
>   sha256 = "sha256:0000000000000000000000000000000000000000000000000000";
> }

sha256-97/MdG9DrHEtOKCRLCTgl6ZEtqLUsaNs9LcAzcyrTF4=

[shamrock@nixos-202503:~/Projects/NixOS/nixpkgs]$ nix-prefetch --expr '{ sha256 }: (builtins.elemAt (builtins.getFlake "github:NixOS/nixpkgs/refs/pull/464759/head").legacyPackages.${builtins.currentSystem}.openafs.srcs 0).overrideAttrs { outputHash = sha256; }' --option extra-experimental-features flakes
The fetcher will be called as follows:
> <unnamed> {
>   sha256 = "sha256:0000000000000000000000000000000000000000000000000000";
> }

sha256-q1NpK5de3Y7tqIC0vDvADN3TT9DzFam0Y/Z5fSDGNFY=

[shamrock@nixos-202503:~/Projects/NixOS/nixpkgs]$ nix-prefetch --expr '{ sha256 }: (builtins.getFlake "github:NixOS/nixpkgs/refs/pull/464759/head").legacyPackages.${builtins.currentSystem}.linuxPackages.openafs.src.overrideAttrs { outputHash = sha256; }' --option extra-experimental-features flakes
The fetcher will be called as follows:
> <unnamed> {
>   sha256 = "sha256:0000000000000000000000000000000000000000000000000000";
> }

sha256-q1NpK5de3Y7tqIC0vDvADN3TT9DzFam0Y/Z5fSDGNFY=

[shamrock@nixos-202503:~/Projects/NixOS/nixpkgs]$ nix-prefetch --expr '{ sha256 }: (builtins.elemAt (builtins.getFlake "github:NixOS/nixpkgs/refs/pull/464759/head").legacyPackages.${builtins.currentSystem}.openafs.srcs 1).overrideAttrs { outputHash = sha256; }' --option extra-experimental-features flakes
The fetcher will be called as follows:
> <unnamed> {
>   sha256 = "sha256:0000000000000000000000000000000000000000000000000000";
> }

sha256-iKa+hnZUllDJCYfj8VEgF+Cqold0ctiARp4p0LqBQlU=

```

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
