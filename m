From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.argoproj-labs_argocd: init at 7.12.4
Date: Thu, 18 Dec 2025 18:16:24 +0000
Message-ID: <472125.r3594332065@nixpkgs.nixlore.dev>
In-Reply-To: <472125@nixpkgs.nixlore.dev>
References: <472125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472125#pullrequestreview-3594332065
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR migrates the Terraform ArgoCD provider from the `oboukili` namespace to the new `argoproj-labs` namespace, reflecting the upstream repository move that occurred over a year ago.

- Adds the new `argoproj-labs_argocd` provider at version 7.12.4
- Marks the old `oboukili_argocd` provider as removed with a migration message

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| `pkgs/applications/networking/cluster/terraform-providers/providers.json` | Adds the new `argoproj-labs_argocd` provider entry with version 7.12.4, including all necessary metadata (hash, homepage, owner, repo, license, and vendorHash) |
| `pkgs/applications/networking/cluster/terraform-providers/default.nix` | Adds removal notice for the old `oboukili_argocd` provider, directing users to the new `argoproj-labs_argocd` provider |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
