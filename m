From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] botan3: 3.8.1 -> 3.9.0; python3Packages.botan3: init at 3.9.0
Date: Tue, 05 Aug 2025 16:03:09 +0000
Message-ID: <431175.rc2254734107@nixpkgs.nixlore.dev>
In-Reply-To: <431175.rc2254693896@nixpkgs.nixlore.dev>
References: <431175@nixpkgs.nixlore.dev> <431175.rc2254693896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431175#discussion_r2254734107
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/botan3/default.nix b/pkgs/development/python-modules/botan3/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  inherit (botan3) src version;
> +  format = "pyproject";
> +
> +  propagatedBuildInputs = [ botan3 ];
> +  nativeBuildInputs = [
> +    setuptools
> +    setuptools-scm
> +  ];

Thanks for your comment, changed in push.
