From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: Remove explicit references to split outputs
Date: Mon, 20 Jul 2026 12:22:50 +0000
Message-ID: <543700.rc3614223616@nixpkgs.nixlore.dev>
In-Reply-To: <543700.rc3613510259@nixpkgs.nixlore.dev>
References: <543700@nixpkgs.nixlore.dev> <543700.rc3613510259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543700#discussion_r3614223616
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -2070,7 +2070,7 @@ let
>      ROracle = old.ROracle.overrideAttrs (attrs: {
>        configureFlags = [
>          "--with-oci-lib=${pkgs.oracle-instantclient.lib}/lib"
> -        "--with-oci-inc=${pkgs.oracle-instantclient.dev}/include"

Yes, absolutely. I overlooked these, and probably should search the `./patches` as well. Will do tonight
