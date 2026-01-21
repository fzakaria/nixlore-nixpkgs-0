From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.13.0 -> 2.20.0, switch build to cmake
Date: Wed, 21 Jan 2026 13:54:49 +0000
Message-ID: <463497.r3687373795@nixpkgs.nixlore.dev>
In-Reply-To: <463497@nixpkgs.nixlore.dev>
References: <463497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463497#pullrequestreview-3687373795
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR updates TensorFlow Lite from version 2.13.0 to 2.20.0 and switches the build system from Bazel to CMake. The change also introduces a new farmhash package as a dependency and adds a new maintainer.

**Changes:**
- Updated tensorflow-lite package from 2.13.0 to 2.20.0 with a complete build system migration from Bazel to CMake
- Added farmhash package (version 1.1) as a new dependency
- Added crazychaoz as a new maintainer

### Reviewed changes

Copilot reviewed 3 out of 3 changed files in this pull request and generated 16 comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/te/tensorflow-lite/package.nix | Complete rewrite to use CMake instead of Bazel, with extensive patching for vendored dependencies and version update to 2.20.0 |
| pkgs/by-name/fa/farmhash/package.nix | New package for Google's FarmHash library (a family of hash functions) |
| maintainers/maintainer-list.nix | Added Stefan Kempinger (crazychaoz) as a maintainer |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
