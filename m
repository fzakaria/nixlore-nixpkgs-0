From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] filezilla: 3.69.6 -> 3.70.5
Date: Wed, 27 May 2026 15:08:23 +0000
Message-ID: <524601.rc3311748811@nixpkgs.nixlore.dev>
In-Reply-To: <524601.patch.efa023cfd7da@nixpkgs.nixlore.dev>
References: <524601@nixpkgs.nixlore.dev> <524601.patch.efa023cfd7da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524601#discussion_r3311748811
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filezilla/package.nix b/pkgs/by-name/fi/filezilla/package.nix
> @@ -22,7 +22,7 @@
>  
>  stdenv.mkDerivation {
>    pname = "filezilla";
> -  version = "3.69.6";
> +  version = "3.70.5";
>  
>    src = fetchsvn {
>      url = "https://svn.filezilla-project.org/svn/FileZilla3/trunk";

rev and the hash must be updated, too
