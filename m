From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/README.md: clarify maintainer removal
Date: Wed, 27 Aug 2025 17:48:18 +0000
Message-ID: <437434.rc2304866222@nixpkgs.nixlore.dev>
In-Reply-To: <437434.patch.77ffc77f539a@nixpkgs.nixlore.dev>
References: <437434@nixpkgs.nixlore.dev> <437434.patch.77ffc77f539a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437434#discussion_r2304866222
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -36,13 +36,13 @@ If you're adding yourself as a maintainer as part of another PR (in which you be
> [...]
>  
>  The inactivity measure is currently not strictly enforced.
>  We would typically look at it if we notice that the author hasn't reacted to package-related notifications for more than 3 months.
>  
> -Removing the maintainer happens by making a PR on the package, adding that person as a reviewer, and then waiting a week for a reaction.
> +Removing the maintainer happens by making a PR, adding that person as a reviewer, and then waiting a week for a reaction.
>  
>  The maintainer is welcome to come back at any time.

This section could use an all-up rewrite.

Heading: sometimes the status is lost through omission (inactivity) and sometimes through commission (bans, deletion of account, etc.) So it's not **how** to lose maintainer status, but **what happens next**.

Suggest "Losing maintainer status" as a result.

Content: the criteria for continuing to be a maintainer is to 
1. Continue to follow the NixOS Nixpkgs guidelines and code of conduct. (The norms.)
2. Be responsive to package-related PRs (though not necessarily issues) in the trailing three months. In practice this is _actually_ in the trailing six months (one NixOS release cycle). And as you point out, if the set of package-related PRs is empty, no problem at all.
3. The work "reacted" is vague to me. What's needed is thoughtful action. Is the PR ill-advised? Request changes and prevent merge. Does it need tweaks? Request changes and help the author move it forward. Is the PR fit for service? Attempt to merge it. Are there mistakes or breakage reported after merge? Address them in an appropriate and respectful way.

The current content suggests that the maintainer can countermand the removal PR with a "reaction". Is that so? I don't think it is. They have to choose to take some more material action, then continue to do so.

The final line, though, is close to perfect. The maintainer is welcome back **when** they choose to act in accordance with the Nixpkgs norms and are able to provide the responsivity needed.
