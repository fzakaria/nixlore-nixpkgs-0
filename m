From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.py-key-value-aio: 0.3.0 -> 0.4.5
Date: Thu, 20 Aug 2026 17:25:10 +0000
Message-ID: <553746.rc3823830740@nixpkgs.nixlore.dev>
In-Reply-To: <553746.patch.300ae5fe2eb3@nixpkgs.nixlore.dev>
References: <553746@nixpkgs.nixlore.dev> <553746.patch.300ae5fe2eb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553746#discussion_r3823830740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14199,10 +14199,6 @@ self: super: with self; {
>  
>    py-key-value-aio = callPackage ../development/python-modules/py-key-value-aio { };
>  
> -  py-key-value-shared = callPackage ../development/python-modules/py-key-value-shared { };
> -
> -  py-key-value-shared-test = callPackage ../development/python-modules/py-key-value-shared-test { };

The removal of those should be extra commits
