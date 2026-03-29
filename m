From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headlamp, headlamp-server, headlamp-frontend: init at 0.41.0
Date: Sun, 29 Mar 2026 19:03:14 +0000
Message-ID: <504779.r4027141219@nixpkgs.nixlore.dev>
In-Reply-To: <504779@nixpkgs.nixlore.dev>
References: <504779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504779#pullrequestreview-4027141219
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Introduces a new `headlamp` package to nixpkgs, packaging the Headlamp Kubernetes UI as an Electron desktop app plus a standalone `headlamp-server` backend, with the frontend built from source.

**Changes:**
- Add `headlamp` (v0.41.0) packaging using `buildGoModule` (server) + `buildNpmPackage` (frontend + Electron shell).
- Install desktop entry and icons, and wrap the system `electron` to run the app.
- Expose `server` and `frontend` via `passthru`.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
