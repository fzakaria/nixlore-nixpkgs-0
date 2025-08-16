From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf2htmlex: init at 0.18.8.rc1
Date: Sat, 16 Aug 2025 00:04:52 +0000
Message-ID: <433307.rc2280045398@nixpkgs.nixlore.dev>
In-Reply-To: <433307.patch.bf29a6134dcd@nixpkgs.nixlore.dev>
References: <433307@nixpkgs.nixlore.dev> <433307.patch.bf29a6134dcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433307#discussion_r2280045398
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdf2htmlex/package.nix b/pkgs/by-name/pd/pdf2htmlex/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "CMAKE_INSTALL_RPATH" (lib.makeLibraryPath [ freetype ]))
> +  ];
> +
> +  meta = {
> +    description = "A tool to convert PDF to HTML";

```suggestion
    description = "Convert PDF to HTML";
```
Not start with the definite or an indefinite article
