From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guake: fix build with newer python version
Date: Wed, 25 Feb 2026 23:29:53 +0000
Message-ID: <493932.rc2856018338@nixpkgs.nixlore.dev>
In-Reply-To: <493932.rc2855276945@nixpkgs.nixlore.dev>
References: <493932@nixpkgs.nixlore.dev> <493932.rc2855276945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493932#discussion_r2856018338
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guake/package.nix b/pkgs/by-name/gu/guake/package.nix
> @@ -2,8 +2,8 @@
>    lib,
>    fetchFromGitHub,
>    fetchpatch,
> -  python311,
> -  python311Packages,
> +  python313,
> +  python313Packages,

Implemented. Before adding distutils, I pinned the version because the lack of distutils was breaking things -- so unpinning works now where it didn't before!
