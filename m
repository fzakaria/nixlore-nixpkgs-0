From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: fix missing DNSSEC DO bit in authoritative response
Date: Wed, 10 Jun 2026 12:24:41 +0000
Message-ID: <530334.r4467712476@nixpkgs.nixlore.dev>
In-Reply-To: <530334@nixpkgs.nixlore.dev>
References: <530334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530334#pullrequestreview-4467712476
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

> [!NOTE]
> Copilot was unable to run its full agentic suite in this review.

This PR applies an upstream-confirmed hotfix to the Technitium DNS Server Nix package to correct DNSSEC DO-bit handling, pending an official upstream release.

**Changes:**
- Add a local patch to the Nix derivation for technitium-dns-server.
- Introduce an upstream source patch adjusting `DnsDatagram` construction to set the EDNS DNSSEC_OK flag when requested.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 3 comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/te/technitium-dns-server/package.nix | Wires the local hotfix patch into the Nix build. |
| pkgs/by-name/te/technitium-dns-server/dnssec-do-bit-fix.patch | Implements the upstream fix for DO-bit/EDNS flag behavior in the server code. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
