From: "cardboardcpu" <cardboardcpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Drop a lot of my maintainership
Date: Wed, 01 Jul 2026 06:20:32 +0000
Message-ID: <537033.rc3503679016@nixpkgs.nixlore.dev>
In-Reply-To: <537033.patch.fd650e4713d3@nixpkgs.nixlore.dev>
References: <537033@nixpkgs.nixlore.dev> <537033.patch.fd650e4713d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537033#discussion_r3503679016
X-GitHub-Login: cardboardcpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/icingaweb2/ipl.nix b/pkgs/servers/icingaweb2/ipl.nix
> @@ -28,9 +28,6 @@ stdenvNoCC.mkDerivation rec {
>      homepage = "https://github.com/Icinga/icinga-php-library";
>      license = lib.licenses.mit;
>      platforms = lib.platforms.all;
> -    maintainers = with lib.maintainers; [
> -      das_j
> -      helsinki-Jo

Is this one accidental? 👀
