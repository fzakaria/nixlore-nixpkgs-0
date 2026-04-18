From: "WitteShadovv" <WitteShadovv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] brave-origin: init at 1.91.157
Date: Sat, 18 Apr 2026 10:37:16 +0000
Message-ID: <511131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511131
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `brave-origin` under `pkgs/by-name/br/brave-origin`, closely mirroring the existing `brave` package structure.
This includes a local `update.sh`, a generated `package.nix`, and support for the upstream-confirmed release artifacts available for `1.91.71`.

I copied most of the files from the already packaged `brave`. If any of the maintainers of that (@uskudnik @rht @JeffLabonte @nasirhm @buckley310 ) have any improvements, want to be added as maintainers too, or have any other plans please tell me.


## Things done
- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Ran the maintainer check: `nix-build lib/tests/maintainers.nix`
- [x] Ran formatting
- [x] Tested the main executable:
  - `./result-brave-origin/bin/brave-origin --version`
- [x] Added maintainer in a separate earlier commit
## Notes
Supported platforms are limited to the upstream artifacts currently published for this release:
- `x86_64-linux`
- `aarch64-darwin`
- `x86_64-darwin`
`aarch64-linux` was not added because no matching upstream install artifact was available.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/511131
base-commit: a733438a1bdaefa449e2919168952b85ad76e2b4
