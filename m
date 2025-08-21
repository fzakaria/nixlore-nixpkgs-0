From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: drop abbradar
Date: Thu, 21 Aug 2025 10:00:20 +0000
Message-ID: <429059.rc2290547065@nixpkgs.nixlore.dev>
In-Reply-To: <429059.patch.978931902c68@nixpkgs.nixlore.dev>
References: <429059@nixpkgs.nixlore.dev> <429059.patch.978931902c68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429059#discussion_r2290547065
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libiberty/package.nix b/pkgs/by-name/li/libiberty/package.nix
> @@ -38,10 +38,7 @@ stdenv.mkDerivation {
>      homepage = "https://gcc.gnu.org/";
>      license = licenses.lgpl2;
>      description = "Collection of subroutines used by various GNU programs";
> -    maintainers = with maintainers; [
> -      abbradar
> -      ericson2314
> -    ];

Rebase went wrong here.
