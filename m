From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedpl: init at 2022.11.1
Date: Sun, 26 Apr 2026 00:48:39 +0000
Message-ID: <513438.rc3142794688@nixpkgs.nixlore.dev>
In-Reply-To: <513438.rc3142490861@nixpkgs.nixlore.dev>
References: <513438@nixpkgs.nixlore.dev> <513438.rc3142490861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513438#discussion_r3142794688
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedpl/package.nix b/pkgs/by-name/on/onedpl/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    onetbb
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "ONEDPL_BACKEND" "dpcpp")
> +  ];
> +
> +  doCheck = false;

I will do them locally, just to make sure everything is alright!
