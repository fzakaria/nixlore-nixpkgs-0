From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Wed, 18 Nov 2026 10:17:55 +0000
Message-ID: <589077.rc4612274264@nixpkgs.nixlore.dev>
In-Reply-To: <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4612274264
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -584,6 +587,114 @@ If a contributor does not want committers to push to their branch, they must unc
> [...]
> +
> +There are two timelines.
> +
> +- The change breaks `master` at this moment.
> +  Revert it immediately.
> +  Do not wait for the reviews, nor for the CI to finish.
> +  Notify the author, the reviewers, and the maintainers of the area within one day.
> +  Then open a pull request with a fix, or a pull request that reverts the revert.

I think it's worth noting that the purpose of opening a pull request is to provide a space for the discussion that had to be skipped because the revert couldn't wait.

I normally think of opening a pull request as saying "I want this change", but that's generally not going to be the case here. And I think making it clear *why* people should open a PR in this circumstance will be useful for framing the discussion.
