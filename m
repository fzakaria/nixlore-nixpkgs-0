From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chartdb: init at 1.19.0
Date: Tue, 23 Dec 2025 01:41:59 +0000
Message-ID: <473469.r3606254571@nixpkgs.nixlore.dev>
In-Reply-To: <473469@nixpkgs.nixlore.dev>
References: <473469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473469#pullrequestreview-3606254571
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR adds chartdb version 1.19.0, an open-source database diagrams editor that allows users to visualize and design database schemas with a single query. The package is built using Node.js 24 and Vite, and includes configuration to hide ChartDB Cloud features for the self-hosted version.

### Key Changes
- New buildNpmPackage derivation for chartdb with Vite build configuration
- Addition of maintainer entry for "malix" to the maintainer list
- Environment variables configured to increase build heap size and hide cloud features

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 4 comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/ch/chartdb/package.nix | Adds the chartdb package definition with npm build configuration, Node.js 24 requirement, and custom install phase for the Vite-built frontend |
| maintainers/maintainer-list.nix | Adds "malix" (Alix Brunet) as a new package maintainer with GitHub profile and GPG key |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
