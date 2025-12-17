From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awstats: 7.9 -> 8.0
Date: Wed, 17 Dec 2025 20:33:41 +0000
Message-ID: <471618.rc2628548251@nixpkgs.nixlore.dev>
In-Reply-To: <471618.rc2628541949@nixpkgs.nixlore.dev>
References: <471618@nixpkgs.nixlore.dev> <471618.rc2628541949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471618#discussion_r2628548251
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awstats/package.nix b/pkgs/by-name/aw/awstats/package.nix
> @@ -27,7 +27,10 @@ perlPackages.buildPerlPackage rec {
>  
>    propagatedBuildOutputs = [ ]; # otherwise out propagates bin -> cycle
>  
> -  buildInputs = [ ]; # plugins will need some
> +  buildInputs = with perlPackages; [
> +    JSONXS
> +    TryTiny
> +  ]; # plugins will need some

I'm not really sure what the comment was referencing originally but sure. And thanks (yours is cute too) :D
