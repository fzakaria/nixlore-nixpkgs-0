From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Sat, 11 Oct 2025 12:26:13 +0000
Message-ID: <450864.rc2422775456@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2422685944@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2422685944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2422775456
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -399,31 +325,21 @@ with lib.maintainers;
> [...]
>    feature-freeze-everyone-else = {
>      members = [ ];
> +    syncGitHub = false;
>      github = "nixpkgs-committers";
>      scope = "Dummy team for the #everyone else' section during feture freezes, not to be used as package maintainers!";
>      shortName = "Everyone else";
>      enableFeatureFreezePing = true;
>    };

Yeah I think hardcoding in the feature freeze script makes more sense, can make that change next week.
