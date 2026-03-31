From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordpass: Add pname and version
Date: Tue, 31 Mar 2026 17:19:55 +0000
Message-ID: <505406.r4038873980@nixpkgs.nixlore.dev>
In-Reply-To: <505406@nixpkgs.nixlore.dev>
References: <505406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505406#pullrequestreview-4038873980
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Ensures the `nordpass` package exposes `pname` and `version` (instead of only `name`) so downstream consumers like `packages.json`/Repology/search can correctly display package identity and versioning.

**Changes:**
- Replace the FHS env wrapper’s `name = "nordpass"` with `inherit (thisPackage) pname version` so the wrapper derivation has proper `pname`/`version`.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
