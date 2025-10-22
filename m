From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 22 Oct 2025 15:00:34 +0000
Message-ID: <450864.rc2452412449@nixpkgs.nixlore.dev>
In-Reply-To: <450864.patch.7ff3f688eef4@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.patch.7ff3f688eef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2452412449
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/feature-freeze-teams.pl b/maintainers/scripts/feature-freeze-teams.pl
> @@ -1,11 +1,11 @@
> [...]
>  
>  # This script generates a list of teams to ping for the Feature Freeze announcement on Discourse.
>  # It's intended to be used by Release Managers before creating such posts.
>  #
> -# The script interactively reads a GitHub username and a corresponding GitHub Personal Access token.
> -# This is required to access the GitHub Teams API so the token needs at least the read:org privilege.
> +# The script uses the credentials from the GitHub CLI (gh)
> +# This is required to access the GitHub Teams API so it needs at least the read:org privilege.

This is a great change. Thanks for doing it @infinisil and @balsoft.
