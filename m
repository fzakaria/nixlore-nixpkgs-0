From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dissolve c3d2 team
Date: Sun, 11 Jan 2026 02:24:23 +0000
Message-ID: <478809.rc2679162314@nixpkgs.nixlore.dev>
In-Reply-To: <478809.rc2679109596@nixpkgs.nixlore.dev>
References: <478809@nixpkgs.nixlore.dev> <478809.rc2679109596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478809#discussion_r2679162314
X-GitHub-Login: SuperSandro2000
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

I wonder why we don't do that like in every test 🤔🤔🤔
