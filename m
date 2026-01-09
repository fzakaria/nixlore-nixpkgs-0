From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deckboard: init at 3.1.4
Date: Fri, 09 Jan 2026 22:49:08 +0000
Message-ID: <478413.rc2677834407@nixpkgs.nixlore.dev>
In-Reply-To: <478413.rc2677464802@nixpkgs.nixlore.dev>
References: <478413@nixpkgs.nixlore.dev> <478413.rc2677464802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478413#discussion_r2677834407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deckboard/package.nix b/pkgs/by-name/de/deckboard/package.nix
> @@ -0,0 +1,53 @@
> +{
> +  lib,
> +  fetchurl,
> +  appimageTools,
> +  makeWrapper,
> +  nix-update-script,
> +  ...

they are only generally needed in modules and some other cases, but not here
