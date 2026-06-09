From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fence: update upstream repo url
Date: Tue, 09 Jun 2026 00:46:23 +0000
Message-ID: <526767.rc3377170742@nixpkgs.nixlore.dev>
In-Reply-To: <526767.patch.c94da05fe469@nixpkgs.nixlore.dev>
References: <526767@nixpkgs.nixlore.dev> <526767.patch.c94da05fe469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526767#discussion_r3377170742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fence/package.nix b/pkgs/by-name/fe/fence/package.nix
> @@ -17,7 +17,7 @@ buildGoModule (finalAttrs: {
>    version = "0.1.58";
>  
>    src = fetchFromGitHub {
> -    owner = "jy-tan";
> +    owner = "fencesandbox";

meta.homepage should also be updated
