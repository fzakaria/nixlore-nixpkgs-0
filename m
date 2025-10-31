From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: expose callPackage
Date: Fri, 31 Oct 2025 08:44:30 +0000
Message-ID: <457116.rc2480545124@nixpkgs.nixlore.dev>
In-Reply-To: <457116.patch.30ba7d34a2c3@nixpkgs.nixlore.dev>
References: <457116@nixpkgs.nixlore.dev> <457116.patch.30ba7d34a2c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457116#discussion_r2480545124
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -354,6 +354,27 @@ self: super: {
>  }
>  ```
>  
> +You can define a custom postgresql extension with `postgresqlBuildExtension` for C and sql extensions, or the `buildPgrxExtension` for pgrx (rust) extensions. It is then possible to use postgresql's `callPackage` method to build the extension:

Let's stick to the "one sentence per line" rule mentioned in the docs' contribution guidelines and do some capitalization:


```suggestion
You can define a custom PostgreSQL extension with `postgresqlBuildExtension` for C and SQL extensions, or with `buildPgrxExtension` for pgrx (Rust) extensions.
It is then possible to use `postgresql`'s `callPackage` method to build the extension:
```

(somehow this still reads the wrong way around imho - you *first* use `callPackage`, and *then* you have access to the builder function, right?)
