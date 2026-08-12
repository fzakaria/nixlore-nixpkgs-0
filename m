From: "sjcobb2022" <sjcobb2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pgactive: init at 2.1.8
Date: Wed, 12 Aug 2026 07:56:25 +0000
Message-ID: <551368.rc3764580403@nixpkgs.nixlore.dev>
In-Reply-To: <551368.rc3756011225@nixpkgs.nixlore.dev>
References: <551368@nixpkgs.nixlore.dev> <551368.rc3756011225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551368#discussion_r3764580403
X-GitHub-Login: sjcobb2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgactive.nix b/pkgs/servers/sql/postgresql/ext/pgactive.nix
> @@ -0,0 +1,96 @@
> [...]
> +    owner = "aws";
> +    repo = "pgactive";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-XkGKhNF9ohfWluKYNGvTRSLgoOp6jYzyaL10BIj0igo=";
> +  };
> +
> +  nativeBuildInputs = [
> +    git

removed entirely https://github.com/NixOS/nixpkgs/pull/551368#discussion_r3764578242
