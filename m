From: "sjcobb2022" <sjcobb2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pgactive: init at 2.1.8
Date: Wed, 12 Aug 2026 07:56:04 +0000
Message-ID: <551368.rc3764578242@nixpkgs.nixlore.dev>
In-Reply-To: <551368.rc3764572231@nixpkgs.nixlore.dev>
References: <551368@nixpkgs.nixlore.dev> <551368.rc3764572231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551368#discussion_r3764578242
X-GitHub-Login: sjcobb2022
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

yep just did that! sorry for the frequent force pushes, I keep on making changes then realizing there is a better way
