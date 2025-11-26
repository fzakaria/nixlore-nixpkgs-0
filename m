From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openboardview: update to 9.95.2 supporting cmake 4, a new update.sh script
Date: Wed, 26 Nov 2025 15:51:43 +0000
Message-ID: <453563.rc2565544722@nixpkgs.nixlore.dev>
In-Reply-To: <453563.rc2529460646@nixpkgs.nixlore.dev>
References: <453563@nixpkgs.nixlore.dev> <453563.rc2529460646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453563#discussion_r2565544722
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openboardview/package.nix b/pkgs/by-name/op/openboardview/package.nix
> @@ -67,9 +65,7 @@ stdenv.mkDerivation rec {
>          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ gtk3 ]}
>      '';
>  
> -  passthru.updateScript = gitUpdater {
> -    ignoredVersions = ''.*\.90\..*'';
> -  };
> +  passthru.updateScript = ./update.sh;

> ASAP? What’s stopping you from taking the `package.nix` file and building the new version locally on your computer?!

Why would I apply local hacks while the fix is dead simple and could have been merged weeks ago? Now the package is not just broken on unstable but also on the 25.11 branch. Great. But yeah.. don't mind it. The updater script is what matters. Sure.
