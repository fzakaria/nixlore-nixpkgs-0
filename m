From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dms-greeter: init at 1.6.0
Date: Fri, 24 Jul 2026 12:54:26 +0000
Message-ID: <545231.r4773315271@nixpkgs.nixlore.dev>
In-Reply-To: <545231@nixpkgs.nixlore.dev>
References: <545231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545231#pullrequestreview-4773315271
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adds a new standalone `dms-greeter` package to nixpkgs (separate from the full Dank Material Shell), pinning upstream Git revisions/hashes in `info.json` and providing an updater script to refresh those pins and recompute `vendorHash`.

**Changes:**
- Introduce a `buildGoModule`-based derivation for `dms-greeter`, embedding the bundled quickshell UI and a pinned `dank-qml-common`.
- Add `info.json` to centralize pinned upstream rev/hash/date/vendorHash inputs.
- Add `update.sh` to update pins and recalculate `vendorHash`.

### Reviewed changes

Copilot reviewed 3 out of 3 changed files in this pull request and generated 2 comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/dm/dms-greeter/package.nix | New `dms-greeter` derivation (Go build + embedded UI + shell completions). |
| pkgs/by-name/dm/dms-greeter/info.json | Pin set for `dank-greeter`/`dank-qml-common` plus computed `vendorHash`. |
| pkgs/by-name/dm/dms-greeter/update.sh | Updater for GitHub pins and `vendorHash` refresh. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
