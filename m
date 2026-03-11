From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] buildstream: 2.6.0 -> 2.7.0
Date: Wed, 11 Mar 2026 21:18:34 +0000
Message-ID: <498933.rc2921051237@nixpkgs.nixlore.dev>
In-Reply-To: <498933.patch.8d1471d73f5e@nixpkgs.nixlore.dev>
References: <498933@nixpkgs.nixlore.dev> <498933.patch.8d1471d73f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498933#discussion_r2921051237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
> @@ -22,16 +22,16 @@
>    enableBuildstreamPlugins ? true,
>  }:
>  
> -python3Packages.buildPythonApplication rec {
> +python3Packages.buildPythonApplication (finalAttrs: {

It seems like on stable we do not support finalAttrs here.
