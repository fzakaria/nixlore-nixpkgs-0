From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] kanidm_1_12: 1.12.1 -> 1.12.2
Date: Thu, 26 Nov 2026 17:19:20 +0000
Message-ID: <593411.c7198824869@nixpkgs.nixlore.dev>
In-Reply-To: <593411@nixpkgs.nixlore.dev>
References: <593411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593411#issuecomment-7198824869
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 593411 --tests`
Commit: [`1dfe2c75b01e57c1c7d9e83358a9a4ac71dcfa94`](https://github.com/NixOS/nixpkgs/commit/1dfe2c75b01e57c1c7d9e83358a9a4ac71dcfa94) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1dfe2c75b01e57c1c7d9e83358a9a4ac71dcfa94..pull/593411/head))
Merge: [`7248354028e8b5731bb4f5f193c2ace838ca572c`](https://github.com/NixOS/nixpkgs/commit/7248354028e8b5731bb4f5f193c2ace838ca572c)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/45846595410/attempts/1

---
### `x86_64-linux`
:x: 5 packages failed to build:

- kanidmWithSecretProvisioning_1_12
- kanidm_1_12
- kanidmWithSecretProvisioning_1_12.tests.kanidm
- kanidm_1_12.tests.kanidm
- kanidm_1_12.tests.kanidm-provisioning (kanidmWithSecretProvisioning_1_12.tests.kanidm-provisioning)

---
### `aarch64-linux`
:x: 2 packages failed to build:

- kanidmWithSecretProvisioning_1_12
- kanidm_1_12
:grey_question: 3 packages not supported on this runner:

- kanidm_1_12.tests.kanidm
- kanidmWithSecretProvisioning_1_12.tests.kanidm
- kanidm_1_12.tests.kanidm-provisioning (kanidmWithSecretProvisioning_1_12.tests.kanidm-provisioning)

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- kanidmWithSecretProvisioning_1_12
- kanidm_1_12
:grey_question: 2 packages not supported on this runner:

- kanidmWithSecretProvisioning_1_12.tests.kanidm
- kanidm_1_12.tests.kanidm

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- kanidmWithSecretProvisioning_1_12
- kanidm_1_12
:grey_question: 2 packages not supported on this runner:

- kanidmWithSecretProvisioning_1_12.tests.kanidm
- kanidm_1_12.tests.kanidm
