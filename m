From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams/cachix: handle team with external membership
Date: Sun, 11 Jan 2026 16:12:59 +0000
Message-ID: <478788.rc2679816339@nixpkgs.nixlore.dev>
In-Reply-To: <478788.rc2679235747@nixpkgs.nixlore.dev>
References: <478788@nixpkgs.nixlore.dev> <478788.rc2679235747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478788#discussion_r2679816339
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

Thanks for the quick feedback - did just that!
