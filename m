From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams/cyberus: handle team with external membership
Date: Thu, 15 Jan 2026 13:48:18 +0000
Message-ID: <478803.rc2694463522@nixpkgs.nixlore.dev>
In-Reply-To: <478803.patch.e20c391ca594@nixpkgs.nixlore.dev>
References: <478803@nixpkgs.nixlore.dev> <478803.patch.e20c391ca594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478803#discussion_r2694463522
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lavacli/package.nix b/pkgs/by-name/la/lavacli/package.nix
> @@ -38,7 +38,6 @@ python3.pkgs.buildPythonApplication rec {
>      homepage = "https://lava.gitlab.io/lavacli/";
>      changelog = "https://gitlab.com/lava/lavacli/-/commits/v${version}?ref_type=tags";
>      license = lib.licenses.agpl3Only;
> -    teams = [ lib.teams.cyberus ];

We discussed, and came up with the following:

* I (@snue) will take over this package (`lavacli`)
* @xanderio and @e1mo take over all other packages here
* @xanderio is a member of the `gitlab` team, so packages maintained by that team already do not need that extra handle.

@wolfgangwalther do you want to prepare these changes?
