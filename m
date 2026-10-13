From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] emacs: patch CVE-2026-108976
Date: Tue, 13 Oct 2026 15:22:49 +0000
Message-ID: <573455.c6148964877@nixpkgs.nixlore.dev>
In-Reply-To: <573455@nixpkgs.nixlore.dev>
References: <573455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573455#issuecomment-6148964877
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And yet, from the point of view of Git, the context is the same, that's why cherry-picking the commit applied cleanly.

Really?  My git cherry-pick fails.  Since the contexts are obviously different, I would be surprised if your git cherry-pick succeeds.

> At any rate, this particular commit is short lived; once Emacs 31.2 is released, it will be dropped. I don't think the difference matters much in this case.

Note that this PR is for the stable release 26.05.  We probably will not bump its Emacs from 30 to 31, unless there are very good reasons.  So this commit probably lives to the end-of-live of 26.05.

I agree that using `cherry picked from commit ...` vs `Not-cherry-picked-because:` is not a big issue though.
