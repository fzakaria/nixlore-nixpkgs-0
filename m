From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Tue, 21 Oct 2025 07:59:21 +0000
Message-ID: <450864.rc2447125642@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2422679485@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2422679485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2447125642
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/get-teams.sh b/ci/get-teams.sh

> I get you, but you also have to understand how this is frustrating for contributors. I've now completed this PR, everything works and was tested, and I'd appreciate substantial reviews to double check my work or a merge, rather than getting distracted by this turning into a discussion ground for such a policy, when it's really not the right place to do so.

Let's be fair: I gave this feedback roughly 8 hours after the PR was opened, so *immediately*. It's not that I gave this when the whole thing was finished already.

I absolutely see that this is frustrating for you. You will also have to see the other side: It's incredibly frustrating for me, when I work for months on that migration to then have more work dumped on my plate.

Merging this bash script now will do exactly two things:
- It will create more work for me to migrate it to `actions/github-script`.
- It will keep me the only person having written much `actions/github-script`, instead of getting more contributors to do it.

This is bad from all angles.

> But please do not block based on a potential future policy, because that can take weeks.

We don't need this to take weeks. The policy is simple enough. We can get feedback from the CI team and the Security team and then just make a decision *to formalize the decision or not*. Again: We *already made the decision to move to github-script* in practice. The PR is just formalizing this into a policy.
