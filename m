From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 22 Oct 2025 16:36:32 +0000
Message-ID: <450864.rc2452684721@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2449220909@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2449220909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2452684721
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -158,13 +158,17 @@ If the team lists no specific membership policy, feel free to merge changes to t
> [...]
> +As an alternative to tracking team members in `team-list.nix`, a corresponding GitHub team can be created and its members subsequently maintained by any org member.
>  When creating the team it should be created with the `nixpkgs-maintainers` team as parent.
>  Once approved, the team will have the right privileges to be pinged and requested for review in Nixpkgs.
>  
>  > [!TIP]
>  > The team name should be as short as possible; because it is nested under the maintainers group, no -maintainers suffix is needed.
>  
> +After the first [weekly team sync](../.github/workflows/team-sync.yml) with the new team, it's then also possible to link it to the entry in `team-list.nix` by setting its `github` field to the GitHub team name.

I'm confused on how this should work. The README tells me to add the `github` field later - how could we add stuff programmatically, i.e. automatically, without the `github` reference in place?

I'm missing something, but I'm not sure what it is.
