From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deye-dummycloud: init at c36009e
Date: Wed, 05 Nov 2025 14:06:36 +0000
Message-ID: <458603.rc2494666013@nixpkgs.nixlore.dev>
In-Reply-To: <458603.patch.8cf0821001c0@nixpkgs.nixlore.dev>
References: <458603@nixpkgs.nixlore.dev> <458603.patch.8cf0821001c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458603#discussion_r2494666013
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deye-dummycloud/package.nix b/pkgs/by-name/de/deye-dummycloud/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "sha256-ARd2Vi305lErYAZ3FN+hXocHCHxC3gr6mbrPn032zxc=";
> +  };
> +  sourceRoot = "source/dummycloud";
> +  npmDepsHash = "sha256-zN+iE9M12osr72z9Jvp80SdLeGahz7drvF+kx7914AE=";
> +
> +  patches = [ ./0001-packge.json-Remove-dev-dependencies-for-repoducible-.patch ];
> +
> +  buildInputs = [ nodejs ];

is it necessary for the build? cuz Npm builder should already include Node
