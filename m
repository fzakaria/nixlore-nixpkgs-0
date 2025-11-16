From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nwjs{,-sdk}: migrate to by-name, drop 32-bit support, 0.102.1 -> 0.111.1, use finalAttrs
Date: Sun, 16 Nov 2025 14:38:05 +0000
Message-ID: <462257.r3470227324@nixpkgs.nixlore.dev>
In-Reply-To: <462257@nixpkgs.nixlore.dev>
References: <462257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462257#pullrequestreview-3470227324
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR migrates the `nwjs` and `nwjs-sdk` packages from the traditional package structure to the modern by-name structure in nixpkgs.

**Key changes:**
- Removed `nwjs` and `nwjs-sdk` definitions from `all-packages.nix`
- Created new `pkgs/by-name/nw/nwjs/package.nix` with the complete package definition
- Created new `pkgs/by-name/nw/nwjs-sdk/package.nix` as a wrapper that overrides nwjs with `sdk = true`

### Reviewed Changes

Copilot reviewed 2 out of 3 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed old nwjs and nwjs-sdk package definitions |
| pkgs/by-name/nw/nwjs/package.nix | New location for nwjs package with all dependencies and build configuration |
| pkgs/by-name/nw/nwjs-sdk/package.nix | New wrapper package that provides the SDK variant of nwjs |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
