From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckstation: drop
Date: Mon, 16 Mar 2026 08:43:44 +0000
Message-ID: <499706.rc2938912448@nixpkgs.nixlore.dev>
In-Reply-To: <499706@nixpkgs.nixlore.dev>
References: <499706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499706#discussion_r2938912448
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pkginfo2/default.nix b/pkgs/development/python-modules/pkginfo2/default.nix
> @@ -20,6 +21,8 @@ buildPythonPackage rec {
>  
>    build-system = [ setuptools ];
>  
> +  dontConfigure = true;

Accidentally included from a different branch? 😅
