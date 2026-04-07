From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutterPackages: refactor
Date: Tue, 07 Apr 2026 20:42:03 +0000
Message-ID: <500309.rc3047754368@nixpkgs.nixlore.dev>
In-Reply-To: <500309.patch.fe90d5a666a4@nixpkgs.nixlore.dev>
References: <500309@nixpkgs.nixlore.dev> <500309.patch.fe90d5a666a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500309#discussion_r3047754368
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
> @@ -96,13 +89,11 @@ lib.extendMkDerivation {
>            }/bin/dart"
>  
>            export HOME="$NIX_BUILD_TOP"
> -          flutter config $flutterFlags --no-analytics &>/dev/null # mute first-run
> -          flutter config $flutterFlags --enable-linux-desktop >/dev/null
> +          # flutter config --no-analytics &>/dev/null # mute first-run

Why is this commented?
