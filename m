From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudquery: init at 6.36.1
Date: Tue, 14 Jul 2026 10:51:40 +0000
Message-ID: <531153.rc3578312625@nixpkgs.nixlore.dev>
In-Reply-To: <531153.rc3573947184@nixpkgs.nixlore.dev>
References: <531153@nixpkgs.nixlore.dev> <531153.rc3573947184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531153#discussion_r3578312625
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudquery/package.nix b/pkgs/by-name/cl/cloudquery/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  subPackages = [
> +    "."
> +  ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/cloudquery/cloudquery/cli/v6/cmd.Version=${finalAttrs.version}"

Done!
