From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] emacs: patch CVE-2026-108976
Date: Tue, 13 Oct 2026 13:09:22 +0000
Message-ID: <573455.c6146286574@nixpkgs.nixlore.dev>
In-Reply-To: <573455@nixpkgs.nixlore.dev>
References: <573455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573455#issuecomment-6146286574
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had forgotten to add the `-x` to `git cherry-pick`. Did it correctly this time, and force-pushed the change.

Is this commit a cherry-pick though?  I do not think so: even though the added contents are the same, their contexts are quite different.  So I think the following suggestion for CI applies:

> Occasionally, commits are not cherry-picked at all, for example when updating minor versions of packages which have already advanced to the next major on unstable.
These commits can optionally be marked with a Not-cherry-picked-because: <reason> footer.

Here is related doc: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions

This is also what I did for similar PRs, such as https://github.com/NixOS/nixpkgs/pull/563598.

I think existing doc is not very clear on this.

Just my 2 cents.
