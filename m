From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] collabora-online: 24.04.13-2 -> 25.04.8-1
Date: Mon, 22 Dec 2025 08:53:18 +0000
Message-ID: <471360.rc2639121714@nixpkgs.nixlore.dev>
In-Reply-To: <471360.patch.e7bef76bc374@nixpkgs.nixlore.dev>
References: <471360@nixpkgs.nixlore.dev> <471360.patch.e7bef76bc374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471360#discussion_r2639121714
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collabora-online/package.nix b/pkgs/by-name/co/collabora-online/package.nix
> @@ -96,13 +85,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    hash = "sha256-bA7oPDF5UUZSj4kG+HKvuzow4GS0oSoyUdPmz7yh2UI=";
>    };
>  
>    npmRoot = "browser";
>  
>    passthru = {
>      libreoffice = libreoffice-collabora; # Used by NixOS module.
> +    updateScript = "./update.sh";

```suggestion
    updateScript = ./update.sh;
```

Quotes must not be used here as we want to refer to the path.
