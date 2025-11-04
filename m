From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antimony: 2022-11-23 -> 0.9.3-unstable-2025-10-12
Date: Tue, 04 Nov 2025 06:43:16 +0000
Message-ID: <458194.rc2488896741@nixpkgs.nixlore.dev>
In-Reply-To: <458194.patch.1baa12bcdad1@nixpkgs.nixlore.dev>
References: <458194@nixpkgs.nixlore.dev> <458194.patch.1baa12bcdad1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458194#discussion_r2488896741
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antimony/package.nix b/pkgs/by-name/an/antimony/package.nix
> @@ -31,7 +32,14 @@ stdenv.mkDerivation {
>      sha256 = "NmOuBewfHqtAim2cNP62LXgRjVWuVUGweV46sY1qjGk=";
>    };
>  
> -  patches = [ ./paths-fix.patch ];
> +  patches = [

Can you please just update the revision to the latest master instead of patching? Antimony stopped doing releases a while back, so it doesn't make sense.
