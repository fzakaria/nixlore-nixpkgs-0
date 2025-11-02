From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle_7: fix meta eval
Date: Sun, 02 Nov 2025 21:07:56 +0000
Message-ID: <457900.rc2485019832@nixpkgs.nixlore.dev>
In-Reply-To: <457900.rc2485018393@nixpkgs.nixlore.dev>
References: <457900@nixpkgs.nixlore.dev> <457900.rc2485018393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457900#discussion_r2485019832
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -15,7 +16,6 @@ let
>        symlinkJoin,
>        concatTextFile,
>        makeSetupHook,
> -      nix-update-script,
>  
>        # This is the "current" version of gradle in nixpkgs.
>        # Used to define the update script.

Already done :)
