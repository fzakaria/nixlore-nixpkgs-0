From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] convertwithmoss: init at 20.3.0
Date: Sat, 13 Dec 2025 16:41:05 +0000
Message-ID: <470158.rc2616404419@nixpkgs.nixlore.dev>
In-Reply-To: <470158.rc2615332038@nixpkgs.nixlore.dev>
References: <470158@nixpkgs.nixlore.dev> <470158.rc2615332038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470158#discussion_r2616404419
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/convertwithmoss/package.nix b/pkgs/by-name/co/convertwithmoss/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  glib,
> +  gtk3,
> +  libxxf86vm,
> +  libxtst,
> +  libGL,
> +  nix-update-script,
> +}:
> +maven.buildMavenPackage rec {

Didn't realize `buildMavenPackage` didn't support this, my bad.
