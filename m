From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ISSUE_TEMPLATE: fix documentation proposal field
Date: Tue, 09 Jun 2026 13:29:23 +0000
Message-ID: <529933.r4459035441@nixpkgs.nixlore.dev>
In-Reply-To: <529933@nixpkgs.nixlore.dev>
References: <529933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529933#pullrequestreview-4459035441
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is intentional. The documentation proposal is meant for the reporter to write a documentation chapter that could be PRed into the actual manual. It's supposed to contain things like `::: {.example}`, which is not part of the GHFM, but is used by our manuals.

The intention is for the reporter to do some of the work, and for the final issue to include a draft of the documentation that will eventually become a PR.
