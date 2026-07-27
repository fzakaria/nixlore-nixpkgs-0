From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.10.2 -> 0.11.0
Date: Mon, 27 Jul 2026 14:50:06 +0000
Message-ID: <546262.r4788313549@nixpkgs.nixlore.dev>
In-Reply-To: <546262@nixpkgs.nixlore.dev>
References: <546262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546262#pullrequestreview-4788313549
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR updates the `open-webui` Nix package to upstream release `0.11.0`, refreshing source hashes and aligning both frontend (npm/Pyodide) and backend (Python) dependencies with upstream changes.

**Changes:**
- Bump `open-webui` from `0.10.2` to `0.11.0` and update the `fetchFromGitHub` hash accordingly.
- Update frontend build inputs: npm dependency hash and Pyodide version/hash.
- Refresh Python runtime dependencies to match upstream migrations (notably `python-jose -> joserfc` and `rapidocr-onnxruntime -> rapidocr`) and add new dependencies.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
