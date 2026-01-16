From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams/cyberus: handle team with external membership
Date: Fri, 16 Jan 2026 07:44:02 +0000
Message-ID: <478803.rc2697352691@nixpkgs.nixlore.dev>
In-Reply-To: <478803.rc2694463522@nixpkgs.nixlore.dev>
References: <478803@nixpkgs.nixlore.dev> <478803.rc2694463522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478803#discussion_r2697352691
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lavacli/package.nix b/pkgs/by-name/la/lavacli/package.nix
> @@ -38,7 +38,6 @@ python3.pkgs.buildPythonApplication rec {
>      homepage = "https://lava.gitlab.io/lavacli/";
>      changelog = "https://gitlab.com/lava/lavacli/-/commits/v${version}?ref_type=tags";
>      license = lib.licenses.agpl3Only;
> -    teams = [ lib.teams.cyberus ];

Made those changes, thanks for the feedback!
