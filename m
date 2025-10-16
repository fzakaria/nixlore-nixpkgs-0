From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.vectorchord: 0.4.2 -> 0.5.3
Date: Thu, 16 Oct 2025 07:08:53 +0000
Message-ID: <436031.rc2434810012@nixpkgs.nixlore.dev>
In-Reply-To: <436031.patch.722c7ede955a@nixpkgs.nixlore.dev>
References: <436031@nixpkgs.nixlore.dev> <436031.patch.722c7ede955a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436031#discussion_r2434810012
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix b/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix
> @@ -1,68 +1,34 @@
> [...]
> -    rust-jemalloc-sys.override (old: {
> -      jemalloc = old.jemalloc.override { disableInitExecTls = true; };
> -    })
> -  );
> -in
>  buildPgrxExtension (finalAttrs: {
>    inherit postgresql;
> -  cargo-pgrx = cargo-pgrx_0_14_1;

`cargo-pgrx_0_14_1` can now be removed as it should be unused. Any takers?
