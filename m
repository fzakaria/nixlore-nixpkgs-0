From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pointcloud: init at 1.2.5
Date: Tue, 28 Oct 2025 09:12:35 +0000
Message-ID: <454969.rc2468626956@nixpkgs.nixlore.dev>
In-Reply-To: <454969.rc2465887491@nixpkgs.nixlore.dev>
References: <454969@nixpkgs.nixlore.dev> <454969.rc2465887491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454969#discussion_r2468626956
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pointcloud/package.nix b/pkgs/servers/sql/postgresql/ext/pointcloud/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/pgpointcloud/pointcloud/pull/379.patch";
> +      hash = "sha256-2UHFm331B14psIsRoNN+aSCkrsaqpe4X1g9LS1fBjhs=";
> +    })
> +  ];

Agreed, done! 

Indeed, I preferred to contribute it upstream directly instead of maintaining a patch in nixpkgs.
