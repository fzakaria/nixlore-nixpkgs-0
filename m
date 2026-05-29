From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: backport performance patch
Date: Fri, 29 May 2026 11:50:55 +0000
Message-ID: <522574.rc3324124397@nixpkgs.nixlore.dev>
In-Reply-To: <522574.patch.06028a8aa501@nixpkgs.nixlore.dev>
References: <522574@nixpkgs.nixlore.dev> <522574.patch.06028a8aa501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522574#discussion_r3324124397
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
> @@ -96,6 +96,10 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-Y/4twUi6DOromSLvg49+XJRicsLni3xZ+rS3nTziuJY=";
>    };
>  
> +  patches = [
> +    ./fix-wakeup-consumption.patch

Please add a comment with more info about the patch
