From: "Coca162" <Coca162@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] space-station-14-launcher: 0.36.1 -> 0.37.1; add coca to maintainers
Date: Sun, 15 Feb 2026 18:57:16 +0000
Message-ID: <481724.rc2809826152@nixpkgs.nixlore.dev>
In-Reply-To: <481724.rc2809784426@nixpkgs.nixlore.dev>
References: <481724@nixpkgs.nixlore.dev> <481724.rc2809784426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481724#discussion_r2809826152
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/space-station-14-launcher/package.nix b/pkgs/by-name/sp/space-station-14-launcher/package.nix
> @@ -113,9 +114,9 @@ buildDotnetModule rec {
>  
>    desktopItems = [
>      (makeDesktopItem {
> -      name = "space-station-14-launcher";
> +      name = pname;
>        exec = meta.mainProgram;
> -      icon = "space-station-14-launcher";
> +      icon = pname;

We do copy the icon to a specified path, but that should be using the pname as well
