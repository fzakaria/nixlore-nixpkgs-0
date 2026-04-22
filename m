From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.11] nuclei: 3.5.1 -> 3.8.0
Date: Wed, 22 Apr 2026 15:16:26 +0000
Message-ID: <512431.r4155828233@nixpkgs.nixlore.dev>
In-Reply-To: <512431@nixpkgs.nixlore.dev>
References: <512431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512431#pullrequestreview-4155828233
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Backports a security-relevant update of the `nuclei` package on the `release-25.11` branch to address CVE-2026-41282 (DSL expression injection), updating the packaged ProjectDiscovery Nuclei release accordingly.

**Changes:**
- Bump `nuclei` from `3.5.1` to `3.8.0`.
- Update upstream source hash and Go module `vendorHash`.
- Refactor the derivation to use `buildGoModule (finalAttrs: { ... })` and reference `finalAttrs` for `src.tag`/changelog.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
