From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] umami: 3.0.3 -> 3.1.0
Date: Fri, 17 Apr 2026 15:18:16 +0000
Message-ID: <510928.rc3101358572@nixpkgs.nixlore.dev>
In-Reply-To: <510928.patch.45ff8698441f@nixpkgs.nixlore.dev>
References: <510928@nixpkgs.nixlore.dev> <510928.patch.45ff8698441f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510928#discussion_r3101358572
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umami/package.nix b/pkgs/by-name/um/umami/package.nix
> @@ -41,15 +42,15 @@ let
>  
>    # Pin the specific version of prisma to the one used by upstream
>    # to guarantee compatibility.
> -  prisma-engines' = prisma-engines_6.overrideAttrs (old: rec {
> -    version = "6.19.0";
> +  prisma-engines' = prisma-engines_7.overrideAttrs (old: rec {

do you need to use `rec` here, or is it possible to use `(finalAttrs: previousAttrs: ...` ?
