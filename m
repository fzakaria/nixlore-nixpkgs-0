From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Mon, 20 Oct 2025 16:35:31 +0000
Message-ID: <450864.rc2445545183@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2422685944@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2422685944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2445545183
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

Done now, `syncGitHub` was removed
