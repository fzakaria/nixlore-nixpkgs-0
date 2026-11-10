From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pg2ods: export PostGre Tables to LibreOffice Spreadsheet
Date: Tue, 10 Nov 2026 17:51:39 +0000
Message-ID: <586069.rc4528471718@nixpkgs.nixlore.dev>
In-Reply-To: <586069.patch.295cf655e406@nixpkgs.nixlore.dev>
References: <586069@nixpkgs.nixlore.dev> <586069.patch.295cf655e406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586069#discussion_r4528471718
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pg2ods/package.nix b/pkgs/by-name/pg/pg2ods/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    idrisLibraries = [ ];
> +
> +    # The Chez Scheme build loads libpq and libz at run time (dlopen);
> +    # wrapProgram below puts them on the library path.
> +    buildInputs = [
> +      libpq
> +      zlib
> +    ];

```suggestion
```
