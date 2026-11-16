From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Mon, 16 Nov 2026 19:15:57 +0000
Message-ID: <589077.rc4590306050@nixpkgs.nixlore.dev>
In-Reply-To: <589077.rc4590115691@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.rc4590115691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4590306050
X-GitHub-Login: RaitoBezarius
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

I initially had a softer wording for CI, I agree with you. I will leave it to "CI bypass if CI itself broke".
