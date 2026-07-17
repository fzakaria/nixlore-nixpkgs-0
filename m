From: "Sinjin2300" <Sinjin2300@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kavita: Expanded Settings Module
Date: Fri, 17 Jul 2026 19:11:57 +0000
Message-ID: <543028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543028
X-GitHub-Login: Sinjin2300
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted more options to make OIDC declaration easier, especially with something sops-nix

## Things done
Added another secret interpolation in line with the existing one. 

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/543028
base-commit: a083d693a15b1e26fb4414e1d0f979f988cc7235
