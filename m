From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vitejs: 7.3.1 -> 8.0.0
Date: Tue, 17 Mar 2026 00:48:55 +0000
Message-ID: <500572.r3957591371@nixpkgs.nixlore.dev>
In-Reply-To: <500572@nixpkgs.nixlore.dev>
References: <500572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500572#pullrequestreview-3957591371
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the `vitejs` Nix package to Vite v8, aligning nixpkgs’ packaged Vite CLI with the upstream major release.

**Changes:**
- Bump `vitejs` from `7.3.1` to `8.0.0` and update the source hash.
- Update the `fetchPnpmDeps` hash for the new dependency set.
- Add `autoPatchelfHook` on Linux during the build to handle native/prebuilt artifacts in the dependency tree.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
