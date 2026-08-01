From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.7.1 -> 3.7.3
Date: Sat, 01 Aug 2026 08:50:20 +0000
Message-ID: <545718.r4834339507@nixpkgs.nixlore.dev>
In-Reply-To: <545718@nixpkgs.nixlore.dev>
References: <545718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545718#pullrequestreview-4834339507
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the `siyuan` package to v3.7.3 in nixpkgs, primarily to pick up upstream security fixes (including CVE fixes called out in the PR description) and refresh all related source/dependency hashes.

**Changes:**
- Bump `siyuan` from 3.7.1 to 3.7.3 and update the `fetchFromGitHub` source hash.
- Update the Go kernel `vendorHash` to match the new kernel sources.
- Update `fetchPnpmDeps` hash and add a Go test skip flag for the upstream `TestSyObjectBase/windows_backslash` subtest.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
