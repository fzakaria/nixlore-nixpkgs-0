From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orioledb: init at 17.20
Date: Fri, 03 Jul 2026 21:23:23 +0000
Message-ID: <513940.rc3521881657@nixpkgs.nixlore.dev>
In-Reply-To: <513940.patch.97a8d845517b@nixpkgs.nixlore.dev>
References: <513940@nixpkgs.nixlore.dev> <513940.patch.97a8d845517b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513940#discussion_r3521881657
X-GitHub-Login: Ma27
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

Can we somehow reasonably assert in here against `postgresql.pname == "orioledb-postgres"` (or mark it as broken otherwise)?
