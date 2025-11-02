From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/bot: allow maintainer merges after committer approval
Date: Sun, 02 Nov 2025 17:53:24 +0000
Message-ID: <451362.c3478144791@nixpkgs.nixlore.dev>
In-Reply-To: <451362@nixpkgs.nixlore.dev>
References: <451362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451362#issuecomment-3478144791
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The @NixOS/nixpkgs-core team approved the change to allow maintainers merge PRs to their packages after committer approval as long as the approval was for the latest state of the PR. In general, pushes to the PR that result in a different SHA should invalidate previous approvals, although this approval covers a theoretical future extension to consider "pure rebases, which neither change the diff, nor the commit messages" as well.

(this extension is hypothetical, I have no plans to do actually do that ...)
