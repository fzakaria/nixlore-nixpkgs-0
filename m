From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avahi: move package to by-name and add avahi-compat override
Date: Fri, 28 Nov 2025 16:12:33 +0000
Message-ID: <465972.r3519464883@nixpkgs.nixlore.dev>
In-Reply-To: <465972@nixpkgs.nixlore.dev>
References: <465972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465972#pullrequestreview-3519464883
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR refactors the avahi package to align with the by-name package structure. The avahi package is moved from `pkgs/development/libraries/avahi` to `pkgs/by-name/av/avahi`, and a new `avahi-compat` package is added at `pkgs/by-name/av/avahi-compat` that provides the libdnssd-compatible variant.

**Key Changes:**
- Moved avahi package to by-name structure at `pkgs/by-name/av/avahi/`
- Created new avahi-compat package that overrides avahi with `withLibdnssdCompat = true`
- Removed manual package definitions from `all-packages.nix` (now auto-imported via by-name)

### Reviewed changes

Copilot reviewed 2 out of 3 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed manual avahi and avahi-compat package definitions that are now auto-imported from by-name |
| pkgs/by-name/av/avahi/package.nix | Moved avahi package to by-name structure with all functionality preserved |
| pkgs/by-name/av/avahi-compat/package.nix | Added new package that provides avahi with libdnssd compatibility via override |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
