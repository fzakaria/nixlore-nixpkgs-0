From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Wed, 09 Dec 2026 17:52:03 +0000
Message-ID: <589077.r6266138575@nixpkgs.nixlore.dev>
In-Reply-To: <589077@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#pullrequestreview-6266138575
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I believe this PR is the wrong step to take. It just makes our contributing guidelines much longer and more complicated than before - but fails to address the underlying problem.

I'm challenging the statement that the reverts in #381981 and #588631 were wrong as reverts. Opening a PR for a revert should always be an option if you disagree. In fact, I'd argue that overall the process has worked out not too bad for the community - while the community consensus might not have been clear to reverters at the time of the merge, the after-revert discussion clearly showed, and in one case even convinced them.

Now, of course there *was* something wrong in both these PRs - and that's the **self-merge in less than a minute**. *This* was the thing that I think most thought was wrong.

Discussing which kind of reverts are good and which are bad and extending the already-way-too-verbose contributing guidelines even more with that just distracts from that problem. We should instead seek to do the following:
1. Forbid *quick* self-merges entirely. Require something like a "cooldown" for self-merges, i.e. they are not allowed within the first day or so, after opening the PR.
2. Possibly even try to enforce this via CI.

There is no harm in that. If something is really urgent to merge - somebody else will be able to come to help and press the button. If nobody wants to step up - then it's probably not urgent enough.
