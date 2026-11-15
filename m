From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] arouteserver: 1.23.2 -> 1.27.0
Date: Sun, 15 Nov 2026 15:17:34 +0000
Message-ID: <588633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588633
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __arouteserver__ from 1.23.2 to 1.27.0.

- Disable `test_peeringdb_429_handling` in `disabledTests` because it tries to connect to `mock.codes/429` over the network, which is unavailable in the Nix sandbox.

### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested:
  - [x] Ran test suite with `pytestCheckHook` (297 passed, 2 deselected).
  - [x] Built locally with `nix-build -A arouteserver`.
  - [x] Verified binary with `./result/bin/arouteserver -h`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588633
base-commit: ae311f17f3d3062dc965711b1206d0c9b0e7f267
