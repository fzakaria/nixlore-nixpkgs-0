From: "JostBrand" <JostBrand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sunshine: 2025.924.154138 -> 2026.516.143833
Date: Thu, 21 May 2026 21:33:46 +0000
Message-ID: <522799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522799
X-GitHub-Login: JostBrand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of Changes

Update Sunshine from **2025.924.154138** to **2026.516.143833**.

This is a major version bump that brings approximately 8 months of upstream changes.

### Notable Changes
- New version requires Boost 1.89.0 (updated patch)
- Added `pipewire` dependency for PipeWire audio capture support ( Hope this fine?)
- Added `glslang` for Vulkan shader compilation
- Now fetches prebuilt FFmpeg binaries from LizardByte/build-deps (new upstream requirement)
- Updated desktop and service file substitution patterns for new upstream naming
- Added `GLAD_SKIP_PIP_INSTALL` to avoid pip bootstrap in sandboxed builds
- Uses system Python with jinja2+setuptools for GLAD OpenGL loader generator
- Upstream now ships package-lock.json, removing the need for generated lockfile

## Release Notes

Refer to https://github.com/LizardByte/Sunshine/releases

## Upstream Release

- https://github.com/LizardByte/Sunshine/releases/tag/v2026.516.143833

---
GitHub: https://github.com/NixOS/nixpkgs/pull/522799
base-commit: 421adecc45a4c603167a194374fdad0f8e4bc397
