From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pg2ods: export PostGre Tables to LibreOffice Spreadsheet
Date: Tue, 10 Nov 2026 17:51:15 +0000
Message-ID: <586069.rc4528467696@nixpkgs.nixlore.dev>
In-Reply-To: <586069.patch.295cf655e406@nixpkgs.nixlore.dev>
References: <586069@nixpkgs.nixlore.dev> <586069.patch.295cf655e406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586069#discussion_r4528467696
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pg2ods/package.nix b/pkgs/by-name/pg/pg2ods/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  zlib,
> +}:
> +
> +let
> +  libraryPath = lib.makeLibraryPath [
> +    libpq
> +    zlib
> +  ];

```suggestion
```
