From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Mon, 16 Nov 2026 19:01:56 +0000
Message-ID: <589077.rc4590152091@nixpkgs.nixlore.dev>
In-Reply-To: <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4590152091
X-GitHub-Login: leona-ya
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

The "nothing  is broken" is not good wording. The reasoning above almost always says that _something_ is broken. I think it would be sensible to distinguish between "breaks everything" (i.e. the second point, maybe also the first in your list above)  and "breaks this package/module".

I may also misunderstand your intent here, as it's not clear to me.
