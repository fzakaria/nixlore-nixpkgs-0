From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: add passthru & improve installPhase
Date: Fri, 10 Apr 2026 23:22:17 +0000
Message-ID: <508532.rc3067121177@nixpkgs.nixlore.dev>
In-Reply-To: <508532.rc3064895410@nixpkgs.nixlore.dev>
References: <508532@nixpkgs.nixlore.dev> <508532.rc3064895410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508532#discussion_r3067121177
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
> @@ -159,6 +166,14 @@ stdenv.mkDerivation (finalAttrs: {
>        genericName = "Desktop client for podman";
>        comment = finalAttrs.meta.description;
>        categories = [ "Utility" ];
> +      keywords = [

The `.flatpak.desktop` file is already part of the source tarball. I think we could just parse it from there, which will guarantee it stays current with upstream preferences.
