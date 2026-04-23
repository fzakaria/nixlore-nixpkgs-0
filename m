From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: 9.10 -> 9.11
Date: Thu, 23 Apr 2026 21:23:30 +0000
Message-ID: <512586.rc3133940307@nixpkgs.nixlore.dev>
In-Reply-To: <512586.patch.afa2ed4af838@nixpkgs.nixlore.dev>
References: <512586@nixpkgs.nixlore.dev> <512586.patch.afa2ed4af838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512586#discussion_r3133940307
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -46,21 +45,13 @@ let
> [...]
>    };
>  
> -  patches = [
> -    ./fix-kill-doctest.patch
> -    # See https://github.com/NixOS/nixpkgs/pull/487081#issuecomment-3953615275,
> -    # https://github.com/NixOS/nixpkgs/issues/495290,
> -    # and https://debbugs.gnu.org/cgi/bugreport.cgi?bug=80477
> -    ./tests-notty-sighup.patch

Can the files containing these patches be deleted now too?
