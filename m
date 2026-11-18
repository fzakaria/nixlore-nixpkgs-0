From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Wed, 18 Nov 2026 10:44:45 +0000
Message-ID: <589077.r5954637769@nixpkgs.nixlore.dev>
In-Reply-To: <589077@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#pullrequestreview-5954637769
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for raising this! It's a really useful discussion regardless of what gets merged!

As a general point, some of this seems to be targeted solely at folk with the commit bit, and some at folk who have _a_ means of getting commits into the maintained branches, e.g. maintainers via the merge bot. For the benefit of the latter category, I'd like to be really clear on what's expected of which category of people. And, given the relative audience sizes, this document should be things that are relevant to as many people as possible who are working on Nixpkgs; anything that's specific to people with the commit bit (e.g. making commits without waiting for review) would be better at https://github.com/NixOS/nixpkgs-committers#committer-responsibilities

In particular, I'd expect it's more-or-less always acceptable to open a PR that reverts a commit _provided_ it's opened to allow and give chance for discussion.
