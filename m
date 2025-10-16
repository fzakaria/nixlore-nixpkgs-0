From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: ensure determinism by not writing python bytecode
Date: Thu, 16 Oct 2025 09:14:51 +0000
Message-ID: <452502.c3409941955@nixpkgs.nixlore.dev>
In-Reply-To: <452502@nixpkgs.nixlore.dev>
References: <452502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452502#issuecomment-3409941955
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452502`
Commit: [`38ad2e78efb131ed1560cc6a45e29ad084fc210c`](https://github.com/NixOS/nixpkgs/commit/38ad2e78efb131ed1560cc6a45e29ad084fc210c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/38ad2e78efb131ed1560cc6a45e29ad084fc210c..pull/452502/head))
Merge: [`eba901ac5c63a5991d486c7e0b4356084859ad5b`](https://github.com/NixOS/nixpkgs/commit/eba901ac5c63a5991d486c7e0b4356084859ad5b)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18554595429

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- cve-bin-tool
- cve-bin-tool.dist
- google-cloud-sdk
- google-cloud-sdk-gce

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- cve-bin-tool
- cve-bin-tool.dist
- google-cloud-sdk
- google-cloud-sdk-gce

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- cve-bin-tool
- cve-bin-tool.dist

  :white_check_mark: 1 package built:

- google-cloud-sdk

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- cve-bin-tool
- cve-bin-tool.dist
- google-cloud-sdk
