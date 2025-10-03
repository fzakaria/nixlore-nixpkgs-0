From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncthing: add guiPasswordFile option, add and move Syncthing tests
Date: Fri, 03 Oct 2025 11:34:52 +0000
Message-ID: <446197.rc2401597794@nixpkgs.nixlore.dev>
In-Reply-To: <446197.rc2401500596@nixpkgs.nixlore.dev>
References: <446197@nixpkgs.nixlore.dev> <446197.rc2401500596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446197#discussion_r2401597794
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
> @@ -67,6 +67,9 @@ let
>          tests = {
>            inherit (nixosTests)
>              syncthing
> +            syncthing-folders
> +            syncthing-guiPassword
> +            syncthing-guiPasswordFile
>              syncthing-init
>              syncthing-many-devices

Oh I'm sorry I got confused a bit. I think it should be commented out in the `all-tests.nix` file, with a comment linking to the nixpkgs issue etc. The line here should be removed completely IMO, to not write the comment twice.
