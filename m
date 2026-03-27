From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metaphlan: init at 4.2.4
Date: Fri, 27 Mar 2026 14:30:34 +0000
Message-ID: <504118.r4021582501@nixpkgs.nixlore.dev>
In-Reply-To: <504118@nixpkgs.nixlore.dev>
References: <504118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504118#pullrequestreview-4021582501
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adds a new Nixpkgs package definition for MetaPhlAn 4.2.4, intentionally excluding the large (~50GB) database from the build and expecting users to provide/download it separately.

**Changes:**
- Introduces `pkgs/by-name/me/metaphlan/package.nix` using `buildPythonApplication` for MetaPhlAn 4.2.4.
- Declares Python runtime dependencies needed for MetaPhlAn’s execution.
- Adds basic `meta` attributes (homepage, license, changelog, mainProgram, maintainer).

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
