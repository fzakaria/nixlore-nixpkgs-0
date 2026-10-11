From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: init at 0.2.0-rc.2
Date: Sun, 11 Oct 2026 09:05:43 +0000
Message-ID: <571214.c6107413866@nixpkgs.nixlore.dev>
In-Reply-To: <571214@nixpkgs.nixlore.dev>
References: <571214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571214#issuecomment-6107413866
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 571214`
Commit: [`50e07b2bb66c27ae75b0018265060df54f111246`](https://github.com/NixOS/nixpkgs/commit/50e07b2bb66c27ae75b0018265060df54f111246) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/50e07b2bb66c27ae75b0018265060df54f111246..pull/571214/head))
Merge: [`1bde6e26dc10306b5e20b4881808c910c67f7b82`](https://github.com/NixOS/nixpkgs/commit/1bde6e26dc10306b5e20b4881808c910c67f7b82)

Triggered by @tlvince (323761)
Logs: https://github.com/tlvince/nixpkgs-review-gha/actions/runs/38126244530/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tlvince-nixos-config.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tlvince-nixos-config.cachix.org-1:PYVWI+uNlq7mSJxFSPDkkCEtaeQeF4WvjtQKa53ZOyM=
  ' \
  /nix/store/2bvpmyb7q5x828imw51q4gxqksfd05qn-deepseek-harness-0.2.0-rc.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tlvince-nixos-config.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tlvince-nixos-config.cachix.org-1:PYVWI+uNlq7mSJxFSPDkkCEtaeQeF4WvjtQKa53ZOyM=
  ' \
  /nix/store/n4nw3dyg25mb8qvvclr6wsilca27cnfa-deepseek-harness-0.2.0-rc.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- deepseek-harness

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- deepseek-harness

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
