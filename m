From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openbao: 2.6.2 -> 2.7.0, openbaoPlugins: init, nixos/openbao: add plugins option
Date: Mon, 14 Sep 2026 15:45:32 +0000
Message-ID: <562994.c5666655965@nixpkgs.nixlore.dev>
In-Reply-To: <562994@nixpkgs.nixlore.dev>
References: <562994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562994#issuecomment-5666655965
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`07e0eb6`](https://github.com/Defelo/nixpkgs-review-gha/commit/07e0eb6c90413a67075ba425b609066fb7c5cc55))

Command: `nixpkgs-review pr 562994`
Commit: [`a3f5ed8d15cd84c6ab733edf8453af5b257c0c09`](https://github.com/NixOS/nixpkgs/commit/a3f5ed8d15cd84c6ab733edf8453af5b257c0c09) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3f5ed8d15cd84c6ab733edf8453af5b257c0c09..pull/562994/head))
Merge: [`ba11d27283cce67d02622a9e3d7bccefaa4be72e`](https://github.com/NixOS/nixpkgs/commit/ba11d27283cce67d02622a9e3d7bccefaa4be72e)

Triggered by @Kranzes (56614642)
Logs: https://github.com/Kranzes/nixpkgs-review-gha/actions/runs/34858674657/attempts/1

---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 22 packages built:

- openbao
- openbaoPlugins.auth-aws
- openbaoPlugins.auth-azure
- openbaoPlugins.auth-gcp
- openbaoPlugins.auth-github
- openbaoPlugins.database-mongodb
- openbaoPlugins.kms-alicloud
- openbaoPlugins.kms-aws
- openbaoPlugins.kms-azure
- openbaoPlugins.kms-gcp
- openbaoPlugins.kms-oci
- openbaoPlugins.kms-ovhcloud
- openbaoPlugins.kms-pkcs11
- openbaoPlugins.kms-tcloudpublic
- openbaoPlugins.secrets-aws
- openbaoPlugins.secrets-azure
- openbaoPlugins.secrets-consul
- openbaoPlugins.secrets-gcp
- openbaoPlugins.secrets-gcpkms
- openbaoPlugins.secrets-gitlab
- openbaoPlugins.secrets-nomad
- openbaoPlugins.secrets-oauthapp

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:x: 1 package failed to build:

- openbaoPlugins.secrets-oauthapp
:white_check_mark: 21 packages built:

- openbao
- openbaoPlugins.auth-aws
- openbaoPlugins.auth-azure
- openbaoPlugins.auth-gcp
- openbaoPlugins.auth-github
- openbaoPlugins.database-mongodb
- openbaoPlugins.kms-alicloud
- openbaoPlugins.kms-aws
- openbaoPlugins.kms-azure
- openbaoPlugins.kms-gcp
- openbaoPlugins.kms-oci
- openbaoPlugins.kms-ovhcloud
- openbaoPlugins.kms-pkcs11
- openbaoPlugins.kms-tcloudpublic
- openbaoPlugins.secrets-aws
- openbaoPlugins.secrets-azure
- openbaoPlugins.secrets-consul
- openbaoPlugins.secrets-gcp
- openbaoPlugins.secrets-gcpkms
- openbaoPlugins.secrets-gitlab
- openbaoPlugins.secrets-nomad

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- openbaoPlugins.database-mongodb
:white_check_mark: 21 packages built:

- openbao
- openbaoPlugins.auth-aws
- openbaoPlugins.auth-azure
- openbaoPlugins.auth-gcp
- openbaoPlugins.auth-github
- openbaoPlugins.kms-alicloud
- openbaoPlugins.kms-aws
- openbaoPlugins.kms-azure
- openbaoPlugins.kms-gcp
- openbaoPlugins.kms-oci
- openbaoPlugins.kms-ovhcloud
- openbaoPlugins.kms-pkcs11
- openbaoPlugins.kms-tcloudpublic
- openbaoPlugins.secrets-aws
- openbaoPlugins.secrets-azure
- openbaoPlugins.secrets-consul
- openbaoPlugins.secrets-gcp
- openbaoPlugins.secrets-gcpkms
- openbaoPlugins.secrets-gitlab
- openbaoPlugins.secrets-nomad
- openbaoPlugins.secrets-oauthapp
