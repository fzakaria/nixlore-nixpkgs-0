From: "tnmt" <tnmt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roots: init at 0.4.1
Date: Mon, 25 May 2026 15:56:14 +0000
Message-ID: <514745.c4535548084@nixpkgs.nixlore.dev>
In-Reply-To: <514745@nixpkgs.nixlore.dev>
References: <514745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514745#issuecomment-4535548084
X-GitHub-Login: tnmt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a quick update for reviewers:

I've now read [`CONTRIBUTING.md#automationai-policy`](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and reworked this PR to comply with it:

- The previous five commits have been squashed into a single `roots: init at 0.4.1` commit (force-pushed).
- The improper `Co-authored-by:` trailer has been replaced with the required `Assisted-by: Claude Code (Claude Opus 4.7)` trailer on the commit.
- The PR description now follows the latest `PULL_REQUEST_TEMPLATE.md` (including the new "Follows the automation/AI policy" checkbox) and explicitly discloses that this contribution was authored with AI assistance, reviewed, built, and tested locally before submission.
