From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] buildstream: 2.6.0 -> 2.7.0
Date: Wed, 11 Mar 2026 22:16:45 +0000
Message-ID: <498933.rc2921284899@nixpkgs.nixlore.dev>
In-Reply-To: <498933.rc2921051237@nixpkgs.nixlore.dev>
References: <498933@nixpkgs.nixlore.dev> <498933.rc2921051237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498933#discussion_r2921284899
X-GitHub-Login: shymega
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

Ah, that's interesting. That explains why the bot couldn't resolve it on its own.

I've updated the commit, and its only updating the version and hash now.
