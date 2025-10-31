From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: drop ttuegel
Date: Fri, 31 Oct 2025 12:13:32 +0000
Message-ID: <454605.c3472820055@nixpkgs.nixlore.dev>
In-Reply-To: <454605@nixpkgs.nixlore.dev>
References: <454605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454605#issuecomment-3472820055
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Per the linked documentation, I am here to object to my removal.

The documentation does not say that maintainers can object this removal without reason. It only says to "wait a week for a reaction".

@ttuegel could you please clarify your reasoning for objecting this removal? Do you intend to actively maintain your packages going forward, which includes reviewing pull requests that you are requested for? Do you intend to trim down the list of packages you maintain instead?

Please note that this is a removal as *maintainer*, which is entirely separate from removing the *committer* status you also have (this is handled elsewhere).

Be assured, the removal is not about you as a person at all. The reason we are continuously cleaning up the maintainer list is simple: We need to deal with 8,500 open pull requests. And we can only do so, if we can bring contributors and reviewers together. Having a review request for inactive maintainers is hurting this process, because neither will automation add the `needs: reviewer` label, nor will contributors understand that they might need to actively look for possible reviewers elsewhere. Even more: packages will appear maintained, because they have listed maintainers, but are in fact not - which might prevent others from stepping up as active maintainers.

Last time I looked, the numbers clearly said that you were not actively responding to review requests: Since the start of 2024, you were "involved" (~requested for review) in 1173 PRs. You interacted with 12 of these.
