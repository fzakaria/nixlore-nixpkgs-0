From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.testresources: drop unused pbr dependency
Date: Thu, 29 Oct 2026 06:56:38 +0000
Message-ID: <580384.c6490124699@nixpkgs.nixlore.dev>
In-Reply-To: <580384@nixpkgs.nixlore.dev>
References: <580384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580384#issuecomment-6490124699
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 580384`
Commit: [`7d5eb9674e93f846fb8f55d0ea6a8d010c9daf23`](https://github.com/NixOS/nixpkgs/commit/7d5eb9674e93f846fb8f55d0ea6a8d010c9daf23) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d5eb9674e93f846fb8f55d0ea6a8d010c9daf23..pull/580384/head))
Merge: [`da77b606b79a668ce105a4dcee3ef80fcc34a99a`](https://github.com/NixOS/nixpkgs/commit/da77b606b79a668ce105a4dcee3ef80fcc34a99a)

Triggered by @anthonyroussel (220084)
Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/40827503916/attempts/1

---
### `x86_64-linux`
:x: 3 packages failed to build:

- canaille
- python313Packages.silver-platter
- python314Packages.silver-platter
:white_check_mark: 92 packages built:

- barbicanclient
- breezy
- devpi-client
- cabal2nix
- flatpak-builder
- glanceclient
- heatclient
- ironicclient
- luarocks-packages-updater
- magnumclient
- manilaclient
- mistralclient
- neutronclient
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- openstackclient
- openstackclient-full
- hydra
- python313Packages.aodhclient
- python313Packages.breezy
- python313Packages.check-manifest
- python313Packages.keystoneauth1
- python313Packages.launchpadlib
- python313Packages.ldappool
- python313Packages.openstacksdk
- python313Packages.os-client-config
- python313Packages.osc-lib
- python313Packages.osc-placement
- python313Packages.oslo-db
- python313Packages.python-barbicanclient
- python313Packages.otcextensions
- python313Packages.python-designateclient
- python313Packages.python-glanceclient
- python313Packages.python-heatclient
- python313Packages.python-ironicclient
- python313Packages.python-keystoneclient
- python313Packages.python-magnumclient
- python313Packages.python-manilaclient
- python313Packages.python-mistralclient
- python313Packages.python-neutronclient
- python313Packages.python-novaclient
- python313Packages.python-octaviaclient
- python313Packages.python-openstackclient
- python313Packages.python-swiftclient
- python313Packages.python-troveclient
- python313Packages.python-watcherclient
- python313Packages.python-zaqarclient
- python313Packages.python-zunclient
- python313Packages.testrepository
- python313Packages.testresources
- python313Packages.python-cinderclient
- python314Packages.aodhclient
- python314Packages.check-manifest
- python314Packages.keystoneauth1
- python314Packages.launchpadlib
- python314Packages.ldappool
- python314Packages.openstacksdk
- python314Packages.os-client-config
- python314Packages.osc-lib
- python314Packages.osc-placement
- python314Packages.oslo-db
- python314Packages.breezy
- python314Packages.python-barbicanclient
- python314Packages.python-cinderclient
- python314Packages.otcextensions
- python314Packages.python-glanceclient
- python314Packages.python-heatclient
- python314Packages.python-ironicclient
- python314Packages.python-keystoneclient
- python314Packages.python-magnumclient
- python314Packages.python-manilaclient
- python314Packages.python-mistralclient
- python314Packages.python-neutronclient
- python314Packages.python-novaclient
- python314Packages.python-octaviaclient
- python314Packages.python-openstackclient
- python314Packages.python-swiftclient
- python314Packages.python-troveclient
- python314Packages.python-watcherclient
- python314Packages.python-zaqarclient
- python314Packages.python-zunclient
- python314Packages.testrepository
- python314Packages.testresources
- silver-platter
- swiftclient
- troveclient
- vcs2l
- watcherclient
- zunclient
- python314Packages.python-designateclient
- prowler

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 70 packages failed to build:

- barbicanclient
- glanceclient
- heatclient
- ironicclient
- magnumclient
- manilaclient
- mistralclient
- neutronclient
- openstackclient
- openstackclient-full
- prowler
- python313Packages.aodhclient
- python313Packages.keystoneauth1
- python313Packages.openstacksdk
- python313Packages.os-client-config
- python313Packages.osc-lib
- python313Packages.osc-placement
- python313Packages.otcextensions
- python313Packages.python-barbicanclient
- python313Packages.python-cinderclient
- python313Packages.python-designateclient
- python313Packages.python-glanceclient
- python313Packages.python-heatclient
- python313Packages.python-ironicclient
- python313Packages.python-keystoneclient
- python313Packages.python-magnumclient
- python313Packages.python-manilaclient
- python313Packages.python-mistralclient
- python313Packages.python-neutronclient
- python313Packages.python-novaclient
- python313Packages.python-octaviaclient
- python313Packages.python-openstackclient
- python313Packages.python-swiftclient
- python313Packages.python-troveclient
- python313Packages.python-watcherclient
- python313Packages.python-zaqarclient
- python313Packages.python-zunclient
- python313Packages.silver-platter
- python314Packages.aodhclient
- python314Packages.keystoneauth1
- python314Packages.ldappool
- python314Packages.openstacksdk
- python314Packages.os-client-config
- python314Packages.osc-lib
- python314Packages.osc-placement
- python314Packages.otcextensions
- python314Packages.python-barbicanclient
- python314Packages.python-cinderclient
- python314Packages.python-designateclient
- python314Packages.python-glanceclient
- python314Packages.python-heatclient
- python314Packages.python-ironicclient
- python314Packages.python-keystoneclient
- python314Packages.python-magnumclient
- python314Packages.python-manilaclient
- python314Packages.python-mistralclient
- python314Packages.python-neutronclient
- python314Packages.python-novaclient
- python314Packages.python-octaviaclient
- python314Packages.python-openstackclient
- python314Packages.python-swiftclient
- python314Packages.python-troveclient
- python314Packages.python-watcherclient
- python314Packages.python-zaqarclient
- python314Packages.python-zunclient
- python314Packages.silver-platter
- swiftclient
- troveclient
- watcherclient
- zunclient
:white_check_mark: 22 packages built:

- breezy
- cabal2nix
- devpi-client
- luarocks-packages-updater
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- python313Packages.breezy
- python313Packages.check-manifest
- python313Packages.launchpadlib
- python313Packages.ldappool
- python313Packages.oslo-db
- python313Packages.testrepository
- python313Packages.testresources
- python314Packages.breezy
- python314Packages.check-manifest
- python314Packages.launchpadlib
- python314Packages.oslo-db
- python314Packages.testrepository
- python314Packages.testresources
- silver-platter
- vcs2l
