From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rimsort: 1.0.76 -> 1.14.1, remove weirdrock from maintainers
Date: Thu, 25 Jun 2026 08:42:03 +0000
Message-ID: <528328.rc3473025974@nixpkgs.nixlore.dev>
In-Reply-To: <528328.patch.90138ba149a6@nixpkgs.nixlore.dev>
References: <528328@nixpkgs.nixlore.dev> <528328.patch.90138ba149a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528328#discussion_r3473025974
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/steamworkspy/default.nix b/pkgs/development/python-modules/steamworkspy/default.nix
> @@ -24,7 +24,7 @@ let
>  
>    library = stdenv.mkDerivation {
>      pname = "steamworkspy-c";
> -    version = rev;
> +    version = "1.5.6-unstable-2026-06-18";

The commit that fixes the format also updates the package. The commit message should mention that.
