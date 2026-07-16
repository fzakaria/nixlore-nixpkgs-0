From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.fastdownload: cleanup, fix
Date: Thu, 16 Jul 2026 21:33:25 +0000
Message-ID: <542716.rc3599067210@nixpkgs.nixlore.dev>
In-Reply-To: <542716.rc3599059810@nixpkgs.nixlore.dev>
References: <542716@nixpkgs.nixlore.dev> <542716.rc3599059810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542716#discussion_r3599067210
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastdownload/default.nix b/pkgs/development/python-modules/fastdownload/default.nix
> @@ -2,33 +2,52 @@
> [...]
> +  dependencies = [
>      fastprogress
>      fastcore
>    ];
>  
>    # no real tests
> -  doCheck = false;
> +  # doCheck = false;

Oops. Uncomented.
