From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orioledb: init at 17.20
Date: Sun, 05 Jul 2026 12:46:30 +0000
Message-ID: <513940.rc3524918344@nixpkgs.nixlore.dev>
In-Reply-To: <513940.rc3521881657@nixpkgs.nixlore.dev>
References: <513940@nixpkgs.nixlore.dev> <513940.rc3521881657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513940#discussion_r3524918344
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orioledb/extension.nix b/pkgs/by-name/or/orioledb/extension.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  meta = {
> +    inherit (postgresql.meta) description maintainers;
> +    license = lib.licenses.OR [
> +      lib.licenses.asl20
> +      lib.licenses.postgresql
> +    ];
> +  };

Added an assert and a comment saying we'll need to change the metadata inheritance once this works with stock PG.
