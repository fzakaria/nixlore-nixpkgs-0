From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various: gnome-circle 2026-08-29 updates
Date: Sat, 29 Aug 2026 22:24:36 +0000
Message-ID: <557740.rc3887838047@nixpkgs.nixlore.dev>
In-Reply-To: <557740.patch.72402b97d81b@nixpkgs.nixlore.dev>
References: <557740@nixpkgs.nixlore.dev> <557740.patch.72402b97d81b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557740#discussion_r3887838047
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keypunch/package.nix b/pkgs/by-name/ke/keypunch/package.nix
> @@ -54,6 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [ libadwaita ];
>  
> +  mesonBuildType = "release";

Replying to the badly phrased commit message here:

> Keypunch builds with the in-development assets otherwise which was the case before.

I don't understand this sentence.

> Setting mesonBuildType is necessary for the package to be build with the correct assets.

1. Grammar... 
2. Is this something new needed since the version bump? If so, please amend this diff hunk to the previous commit.
3. Maybe links to the source code would be nice.
4. The explanation fits better in a Nix code comment and not the Git commit message.
