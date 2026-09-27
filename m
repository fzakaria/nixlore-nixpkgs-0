From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickhouse-sqlalchemy: init at 0.3.2-unstable-2025-11-24
Date: Sun, 27 Sep 2026 15:06:30 +0000
Message-ID: <560830.rc4115829341@nixpkgs.nixlore.dev>
In-Reply-To: <560830.patch.6c57888f2caa@nixpkgs.nixlore.dev>
References: <560830@nixpkgs.nixlore.dev> <560830.patch.6c57888f2caa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560830#discussion_r4115829341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix b/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    owner = "xzkostyan";
> +    repo = "clickhouse-sqlalchemy";
> +    rev = "25721c3cd6e094ae1853327ab1de3a5d7144acbd";
> +    hash = "sha256-QCwxPZa3DUFCpZeyrynhd+xuXCyAmtNPRQtJqBbisqg=";
> +  };
> +
> +  patches = [
> +    # Support asynch 0.2.x and 0.3.1+

The patches from unmerged PRs must be vendored and the PR should be linked
