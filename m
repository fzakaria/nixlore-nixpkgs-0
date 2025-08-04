From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-25.05] cudaPackages.{nsight_compute,nsight_systems}: fixups from 430797
Date: Mon, 04 Aug 2025 21:57:48 +0000
Message-ID: <431030.c3152517094@nixpkgs.nixlore.dev>
In-Reply-To: <431030@nixpkgs.nixlore.dev>
References: <431030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431030#issuecomment-3152517094
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reported errors are the same as those in https://github.com/NixOS/nixpkgs/pull/430797#issuecomment-3148940658, nothing to worry about.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431030 --extra-nixpkgs-config '{
  allowUnfree = true;
  cudaSupport = true;
  cudaCapabilities = [ "8.9" ];
}'`
Commit: `14636cb1163df50e6e366743eca092df18b1ebff`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- cudaPackages.nsight_compute
- cudaPackages.nsight_systems
- cudaPackages_11.nsight_compute
- cudaPackages_11.nsight_systems

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- cudaPackages.nsight_compute
- cudaPackages.nsight_systems
- cudaPackages_11.nsight_compute
- cudaPackages_11.nsight_systems

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431030 --extra-nixpkgs-config '{
  allowUnfree = true;
  cudaSupport = true;
  cudaCapabilities = [ "8.7" ];
}'`
Commit: `14636cb1163df50e6e366743eca092df18b1ebff`

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- cudaPackages.nsight_systems
- cudaPackages_11.nsight_systems

  :white_check_mark: 2 packages built:

- cudaPackages.nsight_compute
- cudaPackages_11.nsight_compute

---

Error logs: `aarch64-linux`

cudaPackages.nsight_systems
<pre>copying path '/nix/store/y6gqi0f0ckzvzrmh7jrl8ywdf11a4gf9-stdenv-linux' from 'https://cache.nixos.org'...
structuredAttrs is enabled
Sourcing auto-add-driver-runpath-hook
Using autoAddDriverRunpath
Sourcing fix-elf-files.sh
Sourcing mark-for-cudatoolkit-root-hook
Sourcing auto-add-cuda-compat-runpath-hook
Running phase: qtPreHook
Running phase: unpackPhase
variable $src or $srcs should point to the source</pre>

cudaPackages_11.nsight_systems
<pre>structuredAttrs is enabled
Sourcing auto-add-driver-runpath-hook
Using autoAddDriverRunpath
Sourcing fix-elf-files.sh
Sourcing mark-for-cudatoolkit-root-hook
Sourcing auto-add-cuda-compat-runpath-hook
Running phase: qtPreHook
Running phase: unpackPhase
variable $src or $srcs should point to the source</pre>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431030`
Commit: `14636cb1163df50e6e366743eca092df18b1ebff`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- cudaPackages.nsight_compute
- cudaPackages.nsight_systems
- cudaPackages_11.nsight_compute
- cudaPackages_11.nsight_systems

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- cudaPackages.nsight_compute
- cudaPackages.nsight_systems
- cudaPackages_11.nsight_compute
- cudaPackages_11.nsight_systems
