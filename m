From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-pages.services.default: add expiration support
Date: Sun, 13 Sep 2026 16:46:19 +0000
Message-ID: <559642.rc4000195030@nixpkgs.nixlore.dev>
In-Reply-To: <559642.patch.8e38e4de421c@nixpkgs.nixlore.dev>
References: <559642@nixpkgs.nixlore.dev> <559642.patch.8e38e4de421c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559642#discussion_r4000195030
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pages/package.nix b/pkgs/by-name/gi/git-pages/package.nix
> @@ -34,14 +38,14 @@ buildGoModule (finalAttrs: {
> [...]
>    ldflags = [
>      "-s"
> -    "-X main.versionOverride=${finalAttrs.src.tag}"
> +    "-X main.versionOverride=01764948"
>    ];
>  
> -  doInstallCheck = true;
> +  doInstallCheck = false;

Why did this change to false? Can we add a comment explaining why?
