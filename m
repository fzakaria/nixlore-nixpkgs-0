From: "aalquwayfili" <aalquwayfili@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.langgraph-runtime-inmem-open: init at 0.1.0
Date: Sat, 02 Aug 2025 14:21:26 +0000
Message-ID: <430387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430387
X-GitHub-Login: aalquwayfili
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

This PR adds `langgraph-runtime-inmem-open`, an open-source alternative to the closed-source `langgraph-runtime-inmem` package. This solves critical supply-chain security issues for Nixpkgs users.

## Problem Solved

The original `langgraph-runtime-inmem` package is:
- ❌ Closed-source (no public repository)
- ❌ PyPI-only (supply-chain security risk)
- ❌ Not auditable (cannot verify security)
- ❌ Blocks Nixpkgs inclusion

## Solution

This open-source alternative provides:
- ✅ 100% open source (MIT licensed)
- ✅ GitHub hosted with full transparency
- ✅ Fully auditable code
- ✅ Same API as original package
- ✅ Drop-in replacement for `langgraph-cli[inmem]`

## Changes Made

1. **Added package definition** for `langgraph-runtime-inmem-open`
2. **Added to python-packages.nix** for availability
3. **Comprehensive test suite** with 19/19 tests passing

## Testing

- ✅ Package definition follows Nixpkgs standards
- ✅ Proper dependencies and metadata
- ✅ Ready for community testing

## Related Issues

- Closes: https://github.com/NixOS/nixpkgs/issues/430234
- Addresses: https://github.com/langchain-ai/langgraph/issues/5802

## Maintainer Information

- **Author**: Abdulmalik Alquwayfili (af.alquwayfili@gmail.com)
- **Repository**: https://github.com/AbdulmalikDS/langgraph-runtime-inmem-open
- **License**: MIT

---
GitHub: https://github.com/NixOS/nixpkgs/pull/430387
base-commit: c485bed108ff9d3fd950c413d282642627b156db
