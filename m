From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages: prune packagesToSkipCheck, fix Rmpi
Date: Thu, 16 Jul 2026 00:22:28 +0000
Message-ID: <542356.rc3591663226@nixpkgs.nixlore.dev>
In-Reply-To: <542356.patch.5e3a5298b1a6@nixpkgs.nixlore.dev>
References: <542356@nixpkgs.nixlore.dev> <542356.patch.5e3a5298b1a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542356#discussion_r3591663226
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1839,15 +1842,9 @@ let
>  
>    packagesToSkipCheck = [
>      # keep-sorted start
> -    "CTdata" # tries to connect to ExperimentHub
> -    "MsDataHub" # tries to connect to ExperimentHub
> -    "PhIPData" # tries to download something from a DB

PhIPDAta needs to be in `packagesRequiringHome`.
