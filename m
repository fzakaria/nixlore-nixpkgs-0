From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minuspod: init at 2.98.2
Date: Sun, 11 Oct 2026 09:43:00 +0000
Message-ID: <568344.c6107696647@nixpkgs.nixlore.dev>
In-Reply-To: <568344@nixpkgs.nixlore.dev>
References: <568344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568344#issuecomment-6107696647
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 568344`
Commit: [`5e28b7574fccba1538c75e07a888d3f453f05afc`](https://github.com/NixOS/nixpkgs/commit/5e28b7574fccba1538c75e07a888d3f453f05afc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e28b7574fccba1538c75e07a888d3f453f05afc..pull/568344/head))
Merge: [`6f7bcc6b4a17846fb3cc9a92361358b86a4da04d`](https://github.com/NixOS/nixpkgs/commit/6f7bcc6b4a17846fb3cc9a92361358b86a4da04d)

Triggered by @tlvince (323761)
Logs: https://github.com/tlvince/nixpkgs-review-gha/actions/runs/38128990737/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tlvince-nixos-config.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tlvince-nixos-config.cachix.org-1:PYVWI+uNlq7mSJxFSPDkkCEtaeQeF4WvjtQKa53ZOyM=
  ' \
  /nix/store/y57z994965d3d35zfgsfmspccvazfhv9-minuspod-2.98.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tlvince-nixos-config.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tlvince-nixos-config.cachix.org-1:PYVWI+uNlq7mSJxFSPDkkCEtaeQeF4WvjtQKa53ZOyM=
  ' \
  /nix/store/g7imaybgkn9cyg27mbxi9i9n70p9aqk0-minuspod-2.98.2
```
---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 1 package built:

- minuspod

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 1 package built:

- minuspod
