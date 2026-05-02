From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.redisvl: init at 0.19.0
Date: Sat, 02 May 2026 16:05:10 +0000
Message-ID: <515745.rc3176874583@nixpkgs.nixlore.dev>
In-Reply-To: <515745.patch.82ffc507e447@nixpkgs.nixlore.dev>
References: <515745@nixpkgs.nixlore.dev> <515745.patch.82ffc507e447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515745#discussion_r3176874583
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/redisvl/default.nix b/pkgs/development/python-modules/redisvl/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "redisvl" ];
> +
> +  # tests require a live Redis server with the search/vector module
> +  doCheck = false;
> +
> +  passthru.updateScript = nix-update-script { };

To be checked: I don't think this is relevant.
