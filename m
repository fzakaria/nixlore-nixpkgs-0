From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubebuilder: 4.10.1 -> 4.13.0
Date: Thu, 05 Mar 2026 03:47:26 +0000
Message-ID: <496771.r3893461829@nixpkgs.nixlore.dev>
In-Reply-To: <496771@nixpkgs.nixlore.dev>
References: <496771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496771#pullrequestreview-3893461829
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the Nixpkgs `kubebuilder` package to the latest upstream release, refreshing source/vendoring hashes and adjusting the Go build target to match the updated upstream build layout.

**Changes:**
- Bump `kubebuilder` from `4.10.1` to `4.13.0`.
- Update `fetchFromGitHub` source hash and `vendorHash` for the new release.
- Switch Go `subPackages` build target from `cmd` to `.`.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
