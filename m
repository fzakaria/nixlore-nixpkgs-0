From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] trailbase: init at 0.32.2
Date: Mon, 17 Aug 2026 13:30:14 +0000
Message-ID: <552737.rc3796769572@nixpkgs.nixlore.dev>
In-Reply-To: <552737.rc3796174760@nixpkgs.nixlore.dev>
References: <552737@nixpkgs.nixlore.dev> <552737.rc3796174760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552737#discussion_r3796769572
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trailbase/package.nix b/pkgs/by-name/tr/trailbase/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  cargoHash = "sha256-RUbP49jXJj8UC2Sww0UlH8uyEpkshi2gewNqZ7XYeG4=";
> +
> +  patches = [ ./skip-pnpm-install.patch ];
> +
> +  pnpmWorkspaces = [ "trailbase-admin-ui..." ];

 https://pnpm.io/filtering#--filter-package_name-1
