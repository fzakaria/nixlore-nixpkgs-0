From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dissolve c3d2 team
Date: Mon, 12 Jan 2026 07:54:34 +0000
Message-ID: <478809.rc2681183520@nixpkgs.nixlore.dev>
In-Reply-To: <478809.rc2679109596@nixpkgs.nixlore.dev>
References: <478809@nixpkgs.nixlore.dev> <478809.rc2679109596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478809#discussion_r2681183520
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/pretalx.nix b/nixos/tests/web-apps/pretalx.nix
> @@ -2,7 +2,7 @@
>  
>  {
>    name = "pretalx";
> -  meta.maintainers = lib.teams.c3d2.members;
> +  meta.maintainers = with lib.maintainers; [ SuperSandro2000 ];

> I didn't know that we where in a hurry

I didn't mean to imply that - I just didn't want to leave an otherwise ready PR unattended, if that was the case. Thanks for fixing it so quickly.
