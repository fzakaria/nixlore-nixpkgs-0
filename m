From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CONTRIBUTING: review and merge conventions
Date: Sun, 31 Aug 2025 11:08:13 +0000
Message-ID: <438686.rc2312408837@nixpkgs.nixlore.dev>
In-Reply-To: <438686.rc2312050067@nixpkgs.nixlore.dev>
References: <438686@nixpkgs.nixlore.dev> <438686.rc2312050067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438686#discussion_r2312408837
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

> I'm not sure requiring authors to directly comment on all individual threads is necessary; I'm not sure that was the intended meaning, but it is a valid interpretation of this wording.
> 
> Sometimes it is obvious from the diff and the "resolved" status that the feedback is addressed, other times it is obvious that the note doesn't need to be addressed in this PR; especially if it says _"not in scope for this PR, but"_.

I now changed this to:

> All suggestions for change, blocking or not, should be acknowledged before merge.
> This can happen implicitly by applying the suggestion, or explicitly by rejecting it.

I think that's better, but I don't know whether it's enough to make it clear. @MattSturgeon what would you propose how to go forward with this part?
