From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.osmc-skin: fix build
Date: Thu, 13 Aug 2026 21:16:11 +0000
Message-ID: <520989.rc3779158614@nixpkgs.nixlore.dev>
In-Reply-To: <520989.patch.7b90c9612bfd@nixpkgs.nixlore.dev>
References: <520989@nixpkgs.nixlore.dev> <520989.patch.7b90c9612bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520989#discussion_r3779158614
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/osmc-skin/default.nix b/pkgs/applications/video/kodi/addons/osmc-skin/default.nix
> @@ -6,7 +6,7 @@
>  buildKodiAddon rec {
>    pname = "osmc-skin";
>    namespace = "skin.osmc";
> -  version = "21.1.1";
> +  version = "21.2.1";

It's very rare that a version bump without a hash bump is correct O.o
