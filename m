From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams/cachix: handle team with external membership
Date: Sun, 11 Jan 2026 10:28:52 +0000
Message-ID: <478788.rc2679418306@nixpkgs.nixlore.dev>
In-Reply-To: <478788.rc2679235747@nixpkgs.nixlore.dev>
References: <478788@nixpkgs.nixlore.dev> <478788.rc2679235747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478788#discussion_r2679418306
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/cachix-agent/default.nix b/nixos/modules/services/system/cachix-agent/default.nix
> @@ -8,8 +8,6 @@ let
>    cfg = config.services.cachix-agent;
>  in
>  {
> -  meta.maintainers = lib.teams.cachix.members;

Did that on the file you commented on, I'm not sure whether you meant just here or for the other packages as well?
