From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ttp-templates: 0.6.14 -> 0.6.18
Date: Sat, 24 Oct 2026 21:00:12 +0000
Message-ID: <578476.c6389471426@nixpkgs.nixlore.dev>
In-Reply-To: <578476@nixpkgs.nixlore.dev>
References: <578476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578476#issuecomment-6389471426
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 578476`
Commit: [`5d6c7abb7924ee48700a9cd8f0b992d878b385a5`](https://github.com/NixOS/nixpkgs/commit/5d6c7abb7924ee48700a9cd8f0b992d878b385a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d6c7abb7924ee48700a9cd8f0b992d878b385a5..pull/578476/head))
Merge: [`0dfc43d4cb078c896a9a8e56baf611298816e66f`](https://github.com/NixOS/nixpkgs/commit/0dfc43d4cb078c896a9a8e56baf611298816e66f)

Triggered by @fabaff (116184)
Logs: https://github.com/fabaff/nixpkgs-review-gha/actions/runs/40130308436/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- bbot
:white_check_mark: 48 packages built:

- ansible
- ansible-lint
- ansible-doctor
- molecule
- napalm
- ansible-navigator
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-config-backup
- pyinfra
- peering-manager
- python313Packages.ansible
- python313Packages.ansible-core
- python313Packages.ansible-compat
- python313Packages.ansible-runner
- python313Packages.ansible-vault
- python313Packages.dynaconf
- python313Packages.molecule
- python313Packages.napalm
- python313Packages.napalm-ros
- python313Packages.netutils
- python313Packages.napalm-hp-procurve
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python313Packages.ttp
- python313Packages.ttp-templates
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-core
- python313Packages.pyinfra
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.napalm-ros
- python314Packages.netutils
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- python314Packages.ttp
- python314Packages.ttp-templates
- scap-security-guide
- tft-cli
- ttp
- python314Packages.ansible-kernel
- python313Packages.ansible-kernel

---
### `aarch64-linux`
:x: 1 package failed to build:

- bbot
:white_check_mark: 48 packages built:

- ansible
- ansible-lint
- ansible-doctor
- molecule
- napalm
- ansible-navigator
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-facts
- pyinfra
- peering-manager
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-core
- python313Packages.ansible-vault
- python313Packages.ansible-runner
- python313Packages.molecule
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-ros
- python313Packages.netutils
- python313Packages.dynaconf
- python313Packages.pytest-ansible
- python313Packages.pyinfra
- python313Packages.ttp
- python313Packages.ttp-templates
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-core
- python313Packages.pytest-testinfra
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.napalm-ros
- python314Packages.netutils
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- python314Packages.ttp
- python314Packages.ttp-templates
- scap-security-guide
- tft-cli
- ttp
- python314Packages.ansible-kernel
- python313Packages.ansible-kernel

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 4 packages failed to build:

- bbot
- pyinfra
- python313Packages.pyinfra
- python314Packages.pyinfra
:white_check_mark: 38 packages built:

- ansible
- ansible-doctor
- ansible-lint
- ansible-navigator
- molecule
- napalm
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-core
- python313Packages.ansible-kernel
- python313Packages.ansible-runner
- python313Packages.ansible-vault
- python313Packages.dynaconf
- python313Packages.molecule
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.netutils
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python313Packages.ttp
- python313Packages.ttp-templates
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-core
- python314Packages.ansible-kernel
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.netutils
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- python314Packages.ttp
- python314Packages.ttp-templates
- tft-cli
- ttp
