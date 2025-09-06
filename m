From: "babeuh" <babeuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multiviewer-for-f1: 1.43.2 -> 2.1.0, fix build issues
Date: Sat, 06 Sep 2025 17:23:05 +0000
Message-ID: <440712.rc2327985618@nixpkgs.nixlore.dev>
In-Reply-To: <440712.patch.8d2c544ef390@nixpkgs.nixlore.dev>
References: <440712@nixpkgs.nixlore.dev> <440712.patch.8d2c544ef390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440712#discussion_r2327985618
X-GitHub-Login: babeuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
> @@ -25,15 +25,15 @@
> [...]
>  in
>  stdenvNoCC.mkDerivation rec {
>    pname = "multiviewer-for-f1";
> -  version = "1.43.2";
> +  version = "2.1.0";
>  
>    src = fetchurl {
>      url = "https://releases.multiviewer.dev/download/${id}/multiviewer-for-f1_${version}_amd64.deb";

Hm, I see that the linked release on the [multiviewer page](https://multiviewer.dev/download) has changed to: `https://releases.multiviewer.app/download/${id}/multiviewer_${version}_amd64.deb`

This should probably be changed to avoid breakage in the future
