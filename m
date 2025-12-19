From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] databricks-cli: 0.278.0 -> 0.281.0
Date: Fri, 19 Dec 2025 23:03:15 +0000
Message-ID: <468939.rc2636523660@nixpkgs.nixlore.dev>
In-Reply-To: <468939.rc2635953337@nixpkgs.nixlore.dev>
References: <468939@nixpkgs.nixlore.dev> <468939.rc2635953337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468939#discussion_r2636523660
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/databricks-cli/package.nix b/pkgs/by-name/da/databricks-cli/package.nix
> @@ -10,13 +10,13 @@
>  
>  buildGoModule (finalAttrs: {
>    pname = "databricks-cli";
> -  version = "0.278.0";
> +  version = "0.279.0";

We could but it should update automatically by r-ryantm bot, basically this PR just disables another one failing test. I can bump version tomorrow.
