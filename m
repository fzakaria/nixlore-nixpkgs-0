From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egl-wayland, egl-wayland2: update to latest upstream commits
Date: Sat, 18 Jul 2026 10:02:43 +0000
Message-ID: <543165.r4728283342@nixpkgs.nixlore.dev>
In-Reply-To: <543165@nixpkgs.nixlore.dev>
References: <543165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543165#pullrequestreview-4728283342
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the contribution. I reviewed the commit structure and message against `CONTRIBUTING.md` and `pkgs/README.md`.

The current commit does not follow the package commit conventions. Package updates should use the `pkg-name: old -> new` format and include a release-notes, changelog, or equivalent upstream reference in the commit message. The comma-separated prefix is also not a documented package prefix, which matters because package prefixes are used to queue automatic builds.

Since these update two independently versioned upstream projects, please split them into two logical commits:

- `egl-wayland: 1.1.21 -> 1.1.21-unstable-2026-01-06`
- `egl-wayland2: 1.0.1 -> 1.0.1-unstable-2026-07-07`

Please include the corresponding upstream comparison URL in each commit body.

Reviewed: commit structure and commit-message conformity with `CONTRIBUTING.md` and `pkgs/README.md`.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
