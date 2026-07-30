From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pywidevine: init at 1.9.0
Date: Thu, 30 Jul 2026 14:39:47 +0000
Message-ID: <547411.r4819956029@nixpkgs.nixlore.dev>
In-Reply-To: <547411@nixpkgs.nixlore.dev>
References: <547411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547411#pullrequestreview-4819956029
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adds new Python packages `pywidevine` (1.9.0) and its dependency `pymp4` to nixpkgs’ Python package set to support Widevine consumers (e.g., Music Assistant’s Apple Music provider).

**Changes:**
- Register `pymp4` and `pywidevine` in `pkgs/top-level/python-packages.nix`.
- Add `pywidevine` Python module derivation, including a small patch for Construct 2.10 compatibility.
- Add `pymp4` Python module derivation (GitHub snapshot).

### Reviewed changes

Copilot reviewed 4 out of 4 changed files in this pull request and generated 3 comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/python-packages.nix | Exposes `pymp4` and `pywidevine` in the Python package set. |
| pkgs/development/python-modules/pywidevine/default.nix | New `pywidevine` package definition (Poetry build, dependencies, metadata). |
| pkgs/development/python-modules/pywidevine/construct-2.10-compatibility.patch | Adjusts `Const(...)` usage for Construct 2.10 API expectations. |
| pkgs/development/python-modules/pymp4/default.nix | New `pymp4` package definition (Poetry build, dependency relax). |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
