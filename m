From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CONTRIBUTING: review and merge conventions
Date: Sun, 31 Aug 2025 10:28:57 +0000
Message-ID: <438686.rc2312393859@nixpkgs.nixlore.dev>
In-Reply-To: <438686.patch.0ba05751f984@nixpkgs.nixlore.dev>
References: <438686@nixpkgs.nixlore.dev> <438686.patch.0ba05751f984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438686#discussion_r2312393859
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -526,8 +526,17 @@ While this potentially can be understood by reading code, PR discussion or upstr
> [...]
> -Pull requests should not be squash-merged, as this discards information including detail from commit messages, GPG signatures, and authorship.
> +## Review and Merge conventions
> +
> +Comments on Pull Requests are considered non-blocking by default.
> +Every blocking comment must be explicitly marked as such by using GitHub's "Request Changes" review type.
> +All suggestions for change, blocking or not, should be responded to before merge.
> +
> +Pull requests should not be squash-merged, as this discards information including detail from commit messages and authorship.

Only sometimes, though? In the common case of using a squash merge, there is no extra detail or authorship information that needs to be included.  I'm fine with saying it's better to push to the contributor's branch, but I don't think this justification makes sense with regards to how squash merges are actually used.  Maybe it would be better to just be clear that squash merges are on the way out, and the workflow going forward will be to push to the PR branch, without trying to explicitly argue against squash merges here.
