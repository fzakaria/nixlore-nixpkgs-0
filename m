From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/treefmt: add markdown-code-runner
Date: Tue, 22 Jul 2025 20:41:20 +0000
Message-ID: <427460.c3104768171@nixpkgs.nixlore.dev>
In-Reply-To: <427460@nixpkgs.nixlore.dev>
References: <427460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427460#issuecomment-3104768171
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converted to draft because of the `DROP BEFORE MERGE` commit in the middle. This pulls in `markdown-code-runner` from the current branch (not the pin), so that I could already do the formatting.

Formatting is done in 3 steps:
- First I fix all syntax errors in nix code blocks in the nixos manual.
- Then I run treefmt->mdcr->nixfmt.
- Then I fix some comments that were imho misplaced due to the auto formatting.

The first commit looks like I would do it, once the new `markdown-code-runner` is available in the pinned nixpkgs.

Ready for review, but not for merge.
