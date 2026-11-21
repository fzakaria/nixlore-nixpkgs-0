From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] luau: 0.738 -> 0.748
Date: Sat, 21 Nov 2026 10:35:37 +0000
Message-ID: <591236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591236
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __luau__ from 0.738 to 0.748.

- Add `python3` to `nativeBuildInputs` (required by CMake configure phase since 0.748).

### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested:
  - [x] Built locally with `nix-build -A luau` (passed `Luau.UnitTest` and `Luau.Conformance`).
  - [x] Verified binary with `./result/bin/luau -h`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591236
base-commit: 8452650e296d7af943552e889d75d7c515bba392
