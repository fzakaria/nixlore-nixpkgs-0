From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.markdown-inline-graphviz-extension: fix build
Date: Mon, 24 Aug 2026 00:32:40 +0000
Message-ID: <554694.rc3840028652@nixpkgs.nixlore.dev>
In-Reply-To: <554694.patch.872a151da325@nixpkgs.nixlore.dev>
References: <554694@nixpkgs.nixlore.dev> <554694.patch.872a151da325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554694#discussion_r3840028652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10392,7 +10392,9 @@ self: super: with self; {
>  
>    markdown-include = callPackage ../development/python-modules/markdown-include { };
>  
> -  markdown-inline-graphviz = callPackage ../development/python-modules/markdown-inline-graphviz { };
> +  markdown-inline-graphviz-extension =

We should have done an alias entry for this
