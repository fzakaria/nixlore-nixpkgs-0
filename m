From: "ElrohirGT" <ElrohirGT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.openeo: init at 0.43.0
Date: Sun, 10 Aug 2025 05:55:33 +0000
Message-ID: <432186.rc2265127207@nixpkgs.nixlore.dev>
In-Reply-To: <432186.rc2265125225@nixpkgs.nixlore.dev>
References: <432186@nixpkgs.nixlore.dev> <432186.rc2265125225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432186#discussion_r2265127207
X-GitHub-Login: ElrohirGT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openeo/default.nix b/pkgs/development/python-modules/openeo/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    requests
> +    urllib3
> +    shapely
> +    numpy
> +    pandas
> +    pystac
> +    deprecated
> +    (xarray.overridePythonAttrs { version = "2025.01.1"; })

If you mean the URL of xarray, it builds fine with the one it has haha. Although it shold fail because of the hash but for some reason it doesn't...
