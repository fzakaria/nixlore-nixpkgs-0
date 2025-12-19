From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sub-store: init at 2.20.61; sub-store-frontend: init at 2.15.85
Date: Fri, 19 Dec 2025 14:33:59 +0000
Message-ID: <472396.r3598836948@nixpkgs.nixlore.dev>
In-Reply-To: <472396@nixpkgs.nixlore.dev>
References: <472396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472396#pullrequestreview-3598836948
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR introduces two new packages for the Sub-Store ecosystem: the backend server and frontend Progressive Web App. Sub-Store is an advanced subscription manager for various proxy clients.

- Adds `sub-store` (v2.20.55) - Node.js backend server with binary wrapper
- Adds `sub-store-frontend` (v2.15.85) - Static Progressive Web App built with pnpm

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/su/sub-store/package.nix | Backend package definition with pnpm build system, creates executable wrapper for the bundled JavaScript |
| pkgs/by-name/su/sub-store-frontend/package.nix | Frontend package definition that builds and installs static web assets for the PWA |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
