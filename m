From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minijail,minijail-tools: refactor and migrate to by-name
Date: Sun, 23 Nov 2025 15:10:10 +0000
Message-ID: <464292.r3497830455@nixpkgs.nixlore.dev>
In-Reply-To: <464292@nixpkgs.nixlore.dev>
References: <464292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464292#pullrequestreview-3497830455
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Copilot reviewed 3 out of 3 changed files in this pull request and generated no new comments.

Comments suppressed due to low confidence (1)
**pkgs/by-name/mi/minijail/package.nix:60**
* The `meta.maintainers` attribute still uses `with lib.maintainers;` pattern, which is inconsistent with the cleanup of other meta attributes in this PR. For consistency, consider removing the `with` statement here as well:
```nix
maintainers = [
  lib.maintainers.pcarrier
  lib.maintainers.qyliss
];
```
---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
