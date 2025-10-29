From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hoomd-blue: 2.3.4 -> 6.0.0, unbreak
Date: Wed, 29 Oct 2025 11:58:36 +0000
Message-ID: <448353.rc2472724962@nixpkgs.nixlore.dev>
In-Reply-To: <448353.patch.126d5152ba43@nixpkgs.nixlore.dev>
References: <448353@nixpkgs.nixlore.dev> <448353.patch.126d5152ba43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448353#discussion_r2472724962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hoomd-blue/default.nix b/pkgs/development/python-modules/hoomd-blue/default.nix
> @@ -1,69 +1,69 @@
> [...]
>    pkgconfig,
>    python,
> -  mpi ? null,
> +  # true or false to enable/disable; null to use upstream defaults
> +  withHpmc ? null,
> +  withMd ? null,
> +  withMetal ? null,
> +  withMpcd ? null,

Can't we just match upstreams default here or are they more complex?
