From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Update OpenStack packages
Date: Fri, 30 Oct 2026 13:22:57 +0000
Message-ID: <580938.c6523871703@nixpkgs.nixlore.dev>
In-Reply-To: <580938@nixpkgs.nixlore.dev>
References: <580938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580938#issuecomment-6523871703
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 580938`
Commit: [`7c62cefc724c2342db2f70deced196c95123772d`](https://github.com/NixOS/nixpkgs/commit/7c62cefc724c2342db2f70deced196c95123772d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7c62cefc724c2342db2f70deced196c95123772d..pull/580938/head))
Merge: [`0257c44d49b776574e38ecb013276fe2a2ae8dee`](https://github.com/NixOS/nixpkgs/commit/0257c44d49b776574e38ecb013276fe2a2ae8dee)

Triggered by @anthonyroussel (220084)
Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/41056278493/attempts/1

---
### `x86_64-linux`
:x: 2 packages failed to build:

- python313Packages.otcextensions
- python314Packages.otcextensions
:white_check_mark: 121 packages built:

- bashate
- barbicanclient
- heatclient
- ironicclient
- glanceclient
- kolla
- liberasurecode
- html5validator
- manilaclient
- magnumclient
- mistralclient
- openstackclient
- neutronclient
- jenkins-job-builder
- openstackclient-full
- python313Packages.cliff
- python313Packages.hacking
- python313Packages.jenkins-job-builder
- python313Packages.keystoneauth1
- python313Packages.openstacksdk
- python313Packages.os-client-config
- python313Packages.osc-lib
- python313Packages.osc-placement
- python313Packages.oslo-concurrency
- python313Packages.oslo-config
- python313Packages.oslo-context
- python313Packages.aodhclient
- python313Packages.oslo-i18n
- python313Packages.oslo-log
- python313Packages.oslo-metrics
- python313Packages.oslo-serialization
- python313Packages.oslo-utils
- python313Packages.osprofiler
- python313Packages.pyeclib
- python313Packages.pyghmi
- python313Packages.python-barbicanclient
- python313Packages.python-cinderclient
- python313Packages.python-designateclient
- python313Packages.python-glanceclient
- python313Packages.python-heatclient
- python313Packages.python-ironicclient
- python313Packages.python-jenkins
- python313Packages.python-keystoneclient
- python313Packages.python-magnumclient
- python313Packages.python-manilaclient
- python313Packages.python-mistralclient
- python313Packages.python-neutronclient
- python313Packages.python-novaclient
- python313Packages.python-octaviaclient
- python313Packages.python-openstackclient
- python313Packages.python-swiftclient
- python313Packages.oslo-db
- python313Packages.python-watcherclient
- python313Packages.python-zaqarclient
- python313Packages.python-zunclient
- python313Packages.python-troveclient
- python313Packages.qiskit-aer
- python313Packages.qiskit-nature
- python313Packages.qiskit-optimization
- python313Packages.reno
- python313Packages.stestr
- python313Packages.stestrCheckHook
- python313Packages.qiskit-finance
- python313Packages.tempest
- python313Packages.swift
- python314Packages.cliff
- python314Packages.hacking
- python314Packages.jenkins-job-builder
- python314Packages.keystoneauth1
- python314Packages.openstacksdk
- python314Packages.os-client-config
- python314Packages.osc-lib
- python314Packages.osc-placement
- python314Packages.oslo-concurrency
- python314Packages.oslo-config
- python314Packages.oslo-context
- python314Packages.oslo-db
- python314Packages.oslo-i18n
- python314Packages.oslo-log
- python314Packages.oslo-metrics
- python314Packages.oslo-serialization
- python314Packages.oslo-utils
- python314Packages.osprofiler
- python314Packages.aodhclient
- python314Packages.pyeclib
- python314Packages.pyghmi
- python314Packages.python-barbicanclient
- python314Packages.python-designateclient
- python314Packages.python-glanceclient
- python314Packages.python-heatclient
- python314Packages.python-ironicclient
- python314Packages.python-jenkins
- python314Packages.python-keystoneclient
- python314Packages.python-magnumclient
- python314Packages.python-manilaclient
- python314Packages.python-mistralclient
- python314Packages.python-neutronclient
- python314Packages.python-novaclient
- python314Packages.python-octaviaclient
- python314Packages.python-openstackclient
- python314Packages.python-swiftclient
- python314Packages.python-cinderclient
- python314Packages.python-watcherclient
- python314Packages.python-zaqarclient
- python314Packages.python-zunclient
- python314Packages.qiskit-aer
- python314Packages.python-troveclient
- python314Packages.qiskit-nature
- python314Packages.qiskit-optimization
- python314Packages.reno
- python314Packages.stestr
- python314Packages.stestrCheckHook
- python314Packages.swift
- python314Packages.tempest
- python314Packages.qiskit-finance
- swiftclient
- troveclient
- watcherclient
- zunclient
- reno
- prowler

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 6 packages failed to build:

- python313Packages.otcextensions
- python313Packages.pyeclib
- python313Packages.swift
- python314Packages.otcextensions
- python314Packages.pyeclib
- python314Packages.swift
:white_check_mark: 109 packages built:

- barbicanclient
- bashate
- glanceclient
- heatclient
- html5validator
- ironicclient
- jenkins-job-builder
- kolla
- liberasurecode
- magnumclient
- manilaclient
- mistralclient
- neutronclient
- openstackclient
- openstackclient-full
- prowler
- python313Packages.aodhclient
- python313Packages.cliff
- python313Packages.hacking
- python313Packages.jenkins-job-builder
- python313Packages.keystoneauth1
- python313Packages.openstacksdk
- python313Packages.os-client-config
- python313Packages.osc-lib
- python313Packages.osc-placement
- python313Packages.oslo-concurrency
- python313Packages.oslo-config
- python313Packages.oslo-context
- python313Packages.oslo-db
- python313Packages.oslo-i18n
- python313Packages.oslo-log
- python313Packages.oslo-metrics
- python313Packages.oslo-serialization
- python313Packages.oslo-utils
- python313Packages.osprofiler
- python313Packages.pyghmi
- python313Packages.python-barbicanclient
- python313Packages.python-cinderclient
- python313Packages.python-designateclient
- python313Packages.python-glanceclient
- python313Packages.python-heatclient
- python313Packages.python-ironicclient
- python313Packages.python-jenkins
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
- python313Packages.reno
- python313Packages.stestr
- python313Packages.stestrCheckHook
- python313Packages.tempest
- python314Packages.aodhclient
- python314Packages.cliff
- python314Packages.hacking
- python314Packages.jenkins-job-builder
- python314Packages.keystoneauth1
- python314Packages.openstacksdk
- python314Packages.os-client-config
- python314Packages.osc-lib
- python314Packages.osc-placement
- python314Packages.oslo-concurrency
- python314Packages.oslo-config
- python314Packages.oslo-context
- python314Packages.oslo-db
- python314Packages.oslo-i18n
- python314Packages.oslo-log
- python314Packages.oslo-metrics
- python314Packages.oslo-serialization
- python314Packages.oslo-utils
- python314Packages.osprofiler
- python314Packages.pyghmi
- python314Packages.python-barbicanclient
- python314Packages.python-cinderclient
- python314Packages.python-designateclient
- python314Packages.python-glanceclient
- python314Packages.python-heatclient
- python314Packages.python-ironicclient
- python314Packages.python-jenkins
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
- python314Packages.reno
- python314Packages.stestr
- python314Packages.stestrCheckHook
- python314Packages.tempest
- reno
- swiftclient
- troveclient
- watcherclient
- zunclient
