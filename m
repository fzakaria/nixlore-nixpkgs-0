From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedpl: init at 2022.11.1
Date: Sat, 25 Apr 2026 19:58:44 +0000
Message-ID: <513438.rc3142490861@nixpkgs.nixlore.dev>
In-Reply-To: <513438.patch.3a51643c664b@nixpkgs.nixlore.dev>
References: <513438@nixpkgs.nixlore.dev> <513438.patch.3a51643c664b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513438#discussion_r3142490861
X-GitHub-Login: kilyanni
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

~~Are there issues with the tests? (E.g. requiring GPU or similar)~~

~~If not, please enable~~
~~Otherwise, leave a small comment explaining why they're off~~
