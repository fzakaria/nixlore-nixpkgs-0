From: "bhark" <bhark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] railway: 5.30.4 -> 5.77.1
Date: Mon, 30 Nov 2026 18:43:53 +0000
Message-ID: <595708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595708
X-GitHub-Login: bhark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bumps railway, and clears its previous blockers:

1. Since v26.11, `cargoSetupHook` has been linking system sqlite. This is added as a build input. 
2. Tests upstream want network and host tools, so these are disabled (and we add `versionCheckHook`). 

Changelog: [https://github.com/railwayapp/cli/releases](https://github.com/railwayapp/cli/releases)

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
    - [x] Basic functionality of all binary files, usually in ./result/bin/.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/595708
base-commit: 6ec5962317417b5aa9a9d411f8405264e3a2aafb
