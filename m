From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicati: 2.1.0.5 -> 2.2.0.1, build from source, add update script
Date: Fri, 05 Dec 2025 08:51:56 +0000
Message-ID: <467649.rc2591889708@nixpkgs.nixlore.dev>
In-Reply-To: <467649.patch.9c3b835d6cee@nixpkgs.nixlore.dev>
References: <467649@nixpkgs.nixlore.dev> <467649.patch.9c3b835d6cee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467649#discussion_r2591889708
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duplicati/package.nix b/pkgs/by-name/du/duplicati/package.nix
> @@ -76,7 +98,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      ];
> -    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
> -    platforms = builtins.attrNames _supportedPlatforms;
> +    platforms = [
> +      "armv7l-linux"
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

```suggestion
    # platforms inherited from dotnet-sdk.
```
