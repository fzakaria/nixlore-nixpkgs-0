From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.crcmod: migrate to pyproject
Date: Wed, 09 Sep 2026 12:58:16 +0000
Message-ID: <561573.c5602215764@nixpkgs.nixlore.dev>
In-Reply-To: <561573@nixpkgs.nixlore.dev>
References: <561573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561573#issuecomment-5602215764
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 561573`
Commit: [`cc9d7e21b41a613ca0ae949053dc5aec9e9bf517`](https://github.com/NixOS/nixpkgs/commit/cc9d7e21b41a613ca0ae949053dc5aec9e9bf517) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc9d7e21b41a613ca0ae949053dc5aec9e9bf517..pull/561573/head))
Merge: [`8479bde0c0c18e42eebc5ec3d6043ecdc0f9bd48`](https://github.com/NixOS/nixpkgs/commit/8479bde0c0c18e42eebc5ec3d6043ecdc0f9bd48)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/34346737189/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- python313Packages.bip-utils
- python314Packages.bip-utils

  :x: 2 packages failed to build:

- python314Packages.apache-beam
- python314Packages.mlcroissant

  :white_check_mark: 49 packages built:

- coolercontrol.coolercontrold
- cve-bin-tool
- esphome
- esphome-device-builder
- glasgow
- gnomeExtensions.freon
- google-cloud-sdk
- google-cloud-sdk-gce
- greaseweazle
- libfx2 (python314Packages.fx2)
- liquidctl
- nitrokey-app2
- pynitrokey
- python313Packages.aiooss2
- python313Packages.apache-beam
- python313Packages.clu
- python313Packages.crcmod
- python313Packages.dm-sonnet
- python313Packages.dvc-oss
- python313Packages.fx2
- python313Packages.liquidctl
- python313Packages.mlcroissant
- python313Packages.nitrokey
- python313Packages.oss2
- python313Packages.ossfs
- python313Packages.pymysensors
- python313Packages.pynitrokey
- python313Packages.smp
- python313Packages.smpclient
- python313Packages.spsdk
- python313Packages.tensorflow-datasets
- python314Packages.aiooss2
- python314Packages.crcmod
- python314Packages.dvc-oss
- python314Packages.liquidctl
- python314Packages.nitrokey
- python314Packages.oss2
- python314Packages.ossfs
- python314Packages.pymysensors
- python314Packages.pynitrokey
- python314Packages.smp
- python314Packages.smpclient
- python314Packages.spsdk
- qcsuper
- scoutsuite
- smpmgr
- tests.home-assistant-components.mysensors
- tockloader
- ubidump

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- python313Packages.bip-utils
- python314Packages.bip-utils

  :white_check_mark: 48 packages built:

- coolercontrol.coolercontrold
- cve-bin-tool
- esphome
- esphome-device-builder
- glasgow
- gnomeExtensions.freon
- google-cloud-sdk
- google-cloud-sdk-gce
- greaseweazle
- libfx2 (python314Packages.fx2)
- liquidctl
- nitrokey-app2
- pynitrokey
- python313Packages.aiooss2
- python313Packages.apache-beam
- python313Packages.crcmod
- python313Packages.dvc-oss
- python313Packages.fx2
- python313Packages.liquidctl
- python313Packages.mlcroissant
- python313Packages.nitrokey
- python313Packages.oss2
- python313Packages.ossfs
- python313Packages.pymysensors
- python313Packages.pynitrokey
- python313Packages.smp
- python313Packages.smpclient
- python313Packages.spsdk
- python314Packages.aiooss2
- python314Packages.apache-beam
- python314Packages.crcmod
- python314Packages.dvc-oss
- python314Packages.liquidctl
- python314Packages.mlcroissant
- python314Packages.nitrokey
- python314Packages.oss2
- python314Packages.ossfs
- python314Packages.pymysensors
- python314Packages.pynitrokey
- python314Packages.smp
- python314Packages.smpclient
- python314Packages.spsdk
- qcsuper
- scoutsuite
- smpmgr
- tests.home-assistant-components.mysensors
- tockloader
- ubidump

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages marked as broken and skipped:

- python313Packages.bip-utils
- python314Packages.bip-utils

  :x: 1 package failed to build:

- esphome-device-builder

  :white_check_mark: 38 packages built:

- cve-bin-tool
- esphome
- glasgow
- google-cloud-sdk
- greaseweazle
- libfx2 (python314Packages.fx2)
- pynitrokey
- python313Packages.aiooss2
- python313Packages.apache-beam
- python313Packages.crcmod
- python313Packages.dvc-oss
- python313Packages.fx2
- python313Packages.mlcroissant
- python313Packages.nitrokey
- python313Packages.oss2
- python313Packages.ossfs
- python313Packages.pymysensors
- python313Packages.pynitrokey
- python313Packages.smp
- python313Packages.smpclient
- python313Packages.spsdk
- python314Packages.aiooss2
- python314Packages.apache-beam
- python314Packages.crcmod
- python314Packages.dvc-oss
- python314Packages.mlcroissant
- python314Packages.nitrokey
- python314Packages.oss2
- python314Packages.ossfs
- python314Packages.pymysensors
- python314Packages.pynitrokey
- python314Packages.smp
- python314Packages.smpclient
- python314Packages.spsdk
- scoutsuite
- smpmgr
- tockloader
- ubidump
