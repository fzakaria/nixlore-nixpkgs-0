From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.postgresql-simple-postgresql-types: unbreak
Date: Mon, 20 Apr 2026 12:38:00 +0000
Message-ID: <511706.rc3110663073@nixpkgs.nixlore.dev>
In-Reply-To: <511706.r4139992666@nixpkgs.nixlore.dev>
References: <511706@nixpkgs.nixlore.dev> <511706.r4139992666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511706#discussion_r3110663073
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1133,6 +1133,10 @@ with haskellLib;
>    pipes-extra = dontCheck super.pipes-extra;
>    posix-pty = dontCheck super.posix-pty; # https://github.com/merijn/posix-pty/issues/12
>    postgresql-binary = dontCheck super.postgresql-binary; # needs a running postgresql server
> +  # only test suite is testcontainers/docker-based
> +  postgresql-simple-postgresql-types = dontCheck super.postgresql-simple-postgresql-types;

Also move to configuration-nix.
