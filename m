From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pointcloud: init at 1.2.5
Date: Sat, 25 Oct 2025 09:13:43 +0000
Message-ID: <454969.rc2462683410@nixpkgs.nixlore.dev>
In-Reply-To: <454969.rc2457889541@nixpkgs.nixlore.dev>
References: <454969@nixpkgs.nixlore.dev> <454969.rc2457889541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454969#discussion_r2462683410
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pointcloud/package.nix b/pkgs/servers/sql/postgresql/ext/pointcloud/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    autoconf
> +    automake
> +    installShellFiles
> +    # for xml2-config
> +    libxml2

Did you try to cross-compile to darwin from linux? That's not supported.
