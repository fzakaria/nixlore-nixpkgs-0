From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CONTRIBUTING: review and merge conventions
Date: Sat, 30 Aug 2025 18:47:45 +0000
Message-ID: <438686.rc2312057658@nixpkgs.nixlore.dev>
In-Reply-To: <438686.rc2312050067@nixpkgs.nixlore.dev>
References: <438686@nixpkgs.nixlore.dev> <438686.rc2312050067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438686#discussion_r2312057658
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -526,7 +526,11 @@ While this potentially can be understood by reading code, PR discussion or upstr
> [...]
>  Package upgrades with more extensive changes require more verbose commit messages.
>  
> -## Merge conventions
> +## Review and Merge conventions
> +
> +Comments on Pull Requests are considered non-blocking by default.
> +Every blocking comment must be explicitly marked as such by using GitHub's "Request Changes" review type.
> +All suggestions for change, blocking or not, should be responded to before merge.

> I'm not sure that was the intended meaning

My intent is essentially: Be kind and don't just flat out ignore a comment someone made by merging over it. Do *something*. Apply the suggestion (could also be without comment) or at least answer that you intentionally did not address that or so. Don't leave the reviewer questioning whether that was just an oversight or not. Of course, if the comment already says "not in scope for here", then maybe even just a :+1: would be enough.
