From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.pybase91: init at 0.2.1
Date: Sat, 28 Mar 2026 22:11:36 +0000
Message-ID: <504513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504513
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add `python3Packages.pybase91`, a PyO3/maturin Python extension for basE91 encoding.

- **PyPI**: [`pybase91`](https://pypi.org/project/pybase91/)
- **API**: `encode(data: bytes) -> bytes`, `decode(data: bytes) -> bytes`, streaming `Encoder`/`Decoder` classes
- **Backend**: Rust via PyO3 and maturin
- **Requires**: Python ≥ 3.11

## Test plan

- [x] Built on `x86_64-linux`: `nix-build -A python3Packages.pybase91`
- [x] `python3 -c "import pybase91; print(pybase91.decode(pybase91.encode(b'hello')))"`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504513
base-commit: 55eaa7023959524cb03b7c1fda41453043fb01cd
