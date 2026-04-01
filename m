From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] defuddle: 0.6.4 -> 0.17.0; rename from defuddle-cli
Date: Wed, 01 Apr 2026 20:15:15 +0000
Message-ID: <499369.rc3024412799@nixpkgs.nixlore.dev>
In-Reply-To: <499369.patch.2b06f82aaf0c@nixpkgs.nixlore.dev>
References: <499369@nixpkgs.nixlore.dev> <499369.patch.2b06f82aaf0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499369#discussion_r3024412799
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/defuddle-cli/package.nix b/pkgs/by-name/de/defuddle-cli/package.nix
> @@ -1,28 +1,32 @@
> [...]
>    fetchFromGitHub,
> -  gitUpdater,
>    lib,
> +  nix-update-script,
>  }:
>  
>  buildNpmPackage rec {
>    pname = "defuddle-cli";

How about renaming the package? The upstream repo name has changed and the main program has always been plain `defuddle`. There seems to be no reason to keep the old name.
