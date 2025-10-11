From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Sat, 11 Oct 2025 09:34:15 +0000
Message-ID: <450864.rc2422686384@nixpkgs.nixlore.dev>
In-Reply-To: <450864.patch.7636389851e3@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.patch.7636389851e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2422686384
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -1122,21 +885,14 @@ with lib.maintainers;
>  
>    release = {
>      members = [ ];
> +    syncGitHub = false;
>      github = "nixos-release-managers";
>      scope = "Manage the current nixpkgs/NixOS release.";
>      shortName = "Release";
>    };

I'm not sure why this team exists in the list at all, since it has no feature freeze ping set up, no members - doesn't seem useful to me.
