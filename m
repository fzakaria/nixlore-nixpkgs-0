From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Mon, 16 Nov 2026 19:15:23 +0000
Message-ID: <589077.rc4590299466@nixpkgs.nixlore.dev>
In-Reply-To: <589077.rc4590152091@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.rc4590152091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4590299466
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -584,6 +587,114 @@ If a contributor does not want committers to push to their branch, they must unc
> [...]
> +There are two timelines.
> +
> +- The change breaks `master` at this moment.
> +  Revert it immediately.
> +  Do not wait for the reviews, nor for the CI to finish.
> +  Notify the author, the reviewers, and the maintainers of the area within one day.
> +  Then open a pull request with a fix, or a pull request that reverts the revert.
> +- Nothing is broken at this moment.

I mean, it's the fluid problem of "brokenness", I agree that almost always something is broken, even if all usecases magically work at a given time T, it may be that at T+3600 they will be broken, hence, this is good for revert.

"Nothing is broken at this moment" means there's no urgency to tend, no user is blocked from rebuilding in the middle of a bunch of important security upgrades, etc. That sort of stuff.

I will wordsmith more.
