From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Mon, 16 Nov 2026 18:58:34 +0000
Message-ID: <589077.rc4590115691@nixpkgs.nixlore.dev>
In-Reply-To: <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4590115691
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -584,6 +587,114 @@ If a contributor does not want committers to push to their branch, they must unc
> [...]
> +> Refer to the pull request or to the commit that you revert.
> +> `This reverts commit <sha>.` alone does not give the reason.
> +
> +There are two timelines.
> +
> +- The change breaks `master` at this moment.
> +  Revert it immediately.
> +  Do not wait for the reviews, nor for the CI to finish.

I disagree with the `Do not wait [...] for the CI to finish`. I don't think we want to encourage people to bypass CI more often. It's primarily an escape hatch if there are no other options IMO.
This is a justified case for CI bypass if CI itself broke.
