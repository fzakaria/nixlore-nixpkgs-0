From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pgactive: init at 2.1.8
Date: Wed, 12 Aug 2026 07:55:09 +0000
Message-ID: <551368.rc3764572231@nixpkgs.nixlore.dev>
In-Reply-To: <551368.patch.e67448e7d43d@nixpkgs.nixlore.dev>
References: <551368@nixpkgs.nixlore.dev> <551368.patch.e67448e7d43d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551368#discussion_r3764572231
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgactive.nix b/pkgs/servers/sql/postgresql/ext/pgactive.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    gitMinimal
> +  ];
> +
> +  postPatch = ''
> +    touch .distgitrev

With this in place, I believe we should be able to remove the dependency on `gitMinimal` entirely, right?
