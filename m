From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: use dynamic GID instead of hardcoded 2000
Date: Sat, 14 Feb 2026 07:49:32 +0000
Message-ID: <486209.r3801208140@nixpkgs.nixlore.dev>
In-Reply-To: <486209@nixpkgs.nixlore.dev>
References: <486209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486209#pullrequestreview-3801208140
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This pull request removes a hardcoded GID (2000) from the timekpr NixOS module to prevent potential conflicts with other services or user-defined groups. The change aligns the module with NixOS best practices by allowing the system to dynamically allocate a GID from the available pool instead of using a fixed value.

**Changes:**
- Removed hardcoded `gid = 2000` from the timekpr group definition

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
