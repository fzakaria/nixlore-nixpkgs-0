From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dos2unix: 7.5.5 -> 7.5.6
Date: Mon, 10 Aug 2026 17:42:21 +0000
Message-ID: <528086.rc3751931789@nixpkgs.nixlore.dev>
In-Reply-To: <528086.patch.22d2f863b58d@nixpkgs.nixlore.dev>
References: <528086@nixpkgs.nixlore.dev> <528086.patch.22d2f863b58d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528086#discussion_r3751931789
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dos2unix/package.nix b/pkgs/by-name/do/dos2unix/package.nix
> @@ -15,16 +15,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  __structuredAttrs = true;
> +  enableParallelBuilding = true;
> +
>    meta = {
>      description = "Convert text files with DOS or Mac line breaks to Unix line breaks and vice versa";
>      homepage = "https://waterlan.home.xs4all.nl/dos2unix.html";
> -    changelog = "https://sourceforge.net/p/dos2unix/dos2unix/ci/dos2unix-${finalAttrs.version}/tree/dos2unix/NEWS.txt?format=raw";
> +    changelog = "https://waterlan.home.xs4all.nl/dos2unix/ChangeLog.txt";

That homepage is a 404 right now
