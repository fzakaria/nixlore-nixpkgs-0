From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sabiql: init at 1.13.0
Date: Tue, 23 Jun 2026 11:13:47 +0000
Message-ID: <533499.rc3459249270@nixpkgs.nixlore.dev>
In-Reply-To: <533499.patch.b87bb0c4990b@nixpkgs.nixlore.dev>
References: <533499@nixpkgs.nixlore.dev> <533499.patch.b87bb0c4990b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533499#discussion_r3459249270
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sabiql/package.nix b/pkgs/by-name/sa/sabiql/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "A fast PostgreSQL TUI written in Rust. driver-less, vim-first, with ER diagrams. No database drivers, no setup, just psql";

```suggestion
    description = "Fast PostgreSQL TUI written in Rust. driver-less, vim-first, with ER diagrams. No database drivers, no setup, just psql";
```
