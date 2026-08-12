From: "byteflavour" <byteflavour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: forgejo-mcp: upstream source has moved from Codeberg to git.b4mad.industries
Date: Wed, 12 Aug 2026 06:01:04 +0000
Message-ID: <551750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551750
X-GitHub-Login: byteflavour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `forgejo-mcp` package (`pkgs/by-name/fo/forgejo-mcp`) still fetches from `codeberg.org/goern/forgejo-mcp`, but that repo is now a read-only mirror. Its own README/banner states:

> Due to the latest policy changes by Codeberg e.V. ... the project has been migrated to https://git.b4mad.industries/agentic-forges/forgejo-mcp. This repository remains as a r/o-mirror.

Development, issues, releases, and container images now happen at the new location; no further releases will land on Codeberg.

@malikwirin — since you're the listed maintainer, would you be open to updating `src`/`homepage`/`changelog` to point at the new forge? Happy to help test or follow up if useful, no pressure either way.

*(Disclosure per the nixpkgs automation/AI policy: this issue was drafted with AI assistance and reviewed by me before submitting.)*

---
GitHub: https://github.com/NixOS/nixpkgs/issues/551750
