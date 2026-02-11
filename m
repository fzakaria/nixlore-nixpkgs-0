From: "aaronsox" <aaronsox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.xai-sdk: init at 1.11.0
Date: Wed, 11 Feb 2026 19:28:43 +0000
Message-ID: <489510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489510
X-GitHub-Login: aaronsox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the official Python SDK for the xAI API (gRPC-based client).

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested, as applicable:
  - [x] Ran `nixpkgs-review` on this PR (4 packages built successfully)
  - [x] Package tests enabled and passing (upstream tests run in Nix sandbox)
  - [x] `pythonImportsCheck` passes
- [x] Tested basic functionality of all binary files (no executables in package)
- [x] Fits [CONTRIBUTING.md].

### Details
- Uses `buildPythonPackage` + `hatchling` + `hatch-fancy-pypi-readme`
- `pythonRelaxDepsHook` for `opentelemetry-sdk` (temporary until #489017)
- Disabled for Python < 3.10 per upstream `requires-python`
- Optional OpenTelemetry HTTP/gRPC exporters included

**Upstream**
- [GitHub](https://github.com/xai-org/xai-sdk-python)
- [PyPI](https://pypi.org/project/xai-sdk/)
- [Docs](https://docs.x.ai/docs)

[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/489510
base-commit: 84eac4e69c8fe887b7423a9c9dc05228c6784723
