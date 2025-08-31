From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CONTRIBUTING: review and merge conventions
Date: Sun, 31 Aug 2025 11:06:14 +0000
Message-ID: <438686.rc2312408226@nixpkgs.nixlore.dev>
In-Reply-To: <438686.rc2312077766@nixpkgs.nixlore.dev>
References: <438686@nixpkgs.nixlore.dev> <438686.rc2312077766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438686#discussion_r2312408226
X-GitHub-Login: wolfgangwalther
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

Superseded by https://github.com/NixOS/nixpkgs/pull/438686#discussion_r2312399728
