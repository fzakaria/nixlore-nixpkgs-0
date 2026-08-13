From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tractor: 5.1.0 -> 5.2.0
Date: Thu, 13 Aug 2026 18:03:52 +0000
Message-ID: <550784.rc3777886868@nixpkgs.nixlore.dev>
In-Reply-To: <550784.rc3776784694@nixpkgs.nixlore.dev>
References: <550784@nixpkgs.nixlore.dev> <550784.rc3776784694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550784#discussion_r3777886868
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tractor/package.nix b/pkgs/by-name/tr/tractor/package.nix
> @@ -17,7 +17,7 @@
>  
>  let
>    # This package should be updated together with pkgs/by-name/ca/carburetor/package.nix

I'm not sure if I should remove or change that comment. These two packages used to ship with the same version number. carburetor is practically a gui wrapper around tractor.  I think since last year the versions diverged, they are both on the latest release but the version numbers are not the same anymore.
