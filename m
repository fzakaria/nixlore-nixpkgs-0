From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 22 Oct 2025 14:26:17 +0000
Message-ID: <450864.rc2452298161@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2450377342@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2450377342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2452298161
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/computed-team-list.nix b/maintainers/computed-team-list.nix
> @@ -0,0 +1,51 @@
> +# Extends ./team-list.nix with synced GitHub information from ./github-teams.json
> +let
> +  githubTeams = builtins.fromJSON (builtins.readFile ./github-teams.json);
> +in

Very unlikely, now moved down
