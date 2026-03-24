From: "vitorpavani" <vitorpavani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gnome: 49.4 -> 50.0
Date: Tue, 24 Mar 2026 08:48:45 +0000
Message-ID: <501286.c4116415165@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286#issuecomment-4116415165
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @bobby285271 — thanks for the feedback, and sorry for the late reply.

**On LLM usage:** Yes, Claude was used as an AI assistant throughout this PR — for researching build requirements (minimum version constraints, upstream changelogs), diagnosing patch failures, and drafting commit messages. All changes were reviewed, tested locally, and verified by me. I think it's only fair to be transparent about this.

**On commit structure:** Understood — we'll restructure the branch to use one commit per package update. The current history has some squashed commits that bundle multiple packages together. We'll split those before requesting a proper review.

A few notes on the current state:
- We saw @nekowinston's branch got `nixosTests.gnome` passing on aarch64-linux — we'd like to align with that work and pick up anything we're missing
- The branch is ~3200 commits behind staging and will need a rebase
- We're actively testing GNOME 50 in a local VM to validate the changes before pushing further
