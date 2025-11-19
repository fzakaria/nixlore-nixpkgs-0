From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lightdm: fix option type validation
Date: Wed, 19 Nov 2025 07:57:44 +0000
Message-ID: <457271.r3481309854@nixpkgs.nixlore.dev>
In-Reply-To: <457271@nixpkgs.nixlore.dev>
References: <457271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457271#pullrequestreview-3481309854
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

[@samunemeth wrote](https://github.com/NixOS/nixpkgs/pull/457271#issuecomment-3547658643)
> I'm still new to contributing,

Don't worry, you're doing fine.  And I really appreciate you finding and fixing that bug in the lightdm module.

[@samunemeth wrote](https://github.com/NixOS/nixpkgs/pull/457271#issuecomment-3547658643)
> is it OK to have 2 commits? Is there a way that I should squash them?

In this case, you should squash the commits since the second commit is merely a fixup of the first commit, and only both commits together form a meaningful logical unit.  You can find more information about how to structure commits in a pull request [here](https://github.com/NixOS/nixpkgs/blob/89c2b2330e733d6cdb5eae7b899326930c2c0648/CONTRIBUTING.md#commit-conventions).

[@samunemeth wrote](https://github.com/NixOS/nixpkgs/pull/457271#issuecomment-3547658643)
> Also, I have looked and the test faild because of a network error. (I suspect Cludflare, there were some problems with it in the last hour.) Can they be rerun? 

Unfortunatelly, from time to time, the CI system experiences some problems and than fails (on many pull requests at once).  *sigh*.  In your case, I suspect https://github.com/NixOS/nixpkgs/issues/462870 being the reason.

In general, to restart the CI (if there is a reasonable expectation that it will succeed), on pushes a slightly modified version of the branch.  I just `git commit --amend` the topmost commit without changing anything else, then push the branch again.  Due to the new commit hash, CI is rerun.

In your case here, you won't even have to do this.  As you will squash those commit (see above), CI will rerun one you push the squashed commit.

[@samunemeth wrote](https://github.com/NixOS/nixpkgs/pull/457271#issuecomment-3547658643)
> Thank you in advance.

Thanks again for your contribution.  I'm glad I can help you.
