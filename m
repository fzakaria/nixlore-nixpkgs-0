From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Sat, 02 Aug 2025 14:41:12 +0000
Message-ID: <430180.rc2249268764@nixpkgs.nixlore.dev>
In-Reply-To: <430180@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2249268764
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dy/dyalog/package.nix b/pkgs/by-name/dy/dyalog/package.nix
> @@ -158,7 +158,7 @@ stdenv.mkDerivation (finalAttrs: {
>      changelog = "https://dyalog.com/dyalog/dyalog-versions/${
>        lib.replaceStrings [ "." ] [ "" ] finalAttrs.shortVersion
>      }.htm";
> -    description = "Dyalog APL interpreter";
> +    description = "APL interpreter";

Also
