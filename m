From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Tue, 21 Oct 2025 20:14:34 +0000
Message-ID: <450864.rc2449591286@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2449209890@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2449209890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2449591286
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -158,13 +158,17 @@ If the team lists no specific membership policy, feel free to merge changes to t
>  > [!IMPORTANT]
>  > If a team says it is a closed group, do not merge additions to the team without an approval by at least one existing member.
>  
> -A corresponding GitHub team can be created by any org member.
> +#### Synced GitHub teams
> +
> +As an alternative to tracking team members in `team-list.nix`, a corresponding GitHub team can be created and its members subsequently maintained by any org member.

It was meant as "the same org member who creates it can also manage the team", but this ambiguity can be removed, I'll do this instead:

```suggestion
As an alternative to tracking team members in `team-list.nix`, a corresponding GitHub team can be created by any org member and its members subsequently managed directly on GitHub.
```
