From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flytectl: init at 0.9.8
Date: Fri, 08 Aug 2025 17:32:49 +0000
Message-ID: <432031.rc2263646947@nixpkgs.nixlore.dev>
In-Reply-To: <432031.patch.6e82548f5255@nixpkgs.nixlore.dev>
References: <432031@nixpkgs.nixlore.dev> <432031.patch.6e82548f5255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432031#discussion_r2263646947
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flytectl/package.nix b/pkgs/by-name/fl/flytectl/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    "-X github.com/flyteorg/flyte/flytestdlib/version.Version=v${version}"
> +    "-X github.com/flyteorg/flyte/flytestdlib/version.Build=${src.rev}"
> +    "-X github.com/flyteorg/flyte/flytestdlib/version.BuildTime=1970-01-01"
> +  ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  doCheck = false;

Preferably add a comment explaining why (e.g. not reproducible/not reliable/needs internet access/etc)
