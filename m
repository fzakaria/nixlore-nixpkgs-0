From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fira: correct references from 'bboxtype' to 'carrois'
Date: Mon, 15 Dec 2025 01:35:28 +0000
Message-ID: <470694.rc2617702276@nixpkgs.nixlore.dev>
In-Reply-To: <470694.patch.f8f771c167af@nixpkgs.nixlore.dev>
References: <470694@nixpkgs.nixlore.dev> <470694.patch.f8f771c167af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470694#discussion_r2617702276
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fira-go/package.nix b/pkgs/by-name/fi/fira-go/package.nix
> @@ -4,12 +4,14 @@
> [...]
>    version = "1.001";
>  
>    src = fetchzip {
> -    url = "https://github.com/bBoxType/FiraGo/archive/9882ba0851f88ab904dc237f250db1d45641f45d.zip";
> +    url = "https://carrois.com/downloads/FiraGO/Download_Folder_FiraGO_${
> +      lib.replaceStrings [ "." ] [ "" ] version
> +    }.zip";
>      hash = "sha256-WwgPg7OLrXBjR6oHG5061RO3HeNkj2Izs6ktwIxVw9o=";

```suggestion
    hash = "sha256-+lw4dh7G/Xv3pzGXdMUl9xNc2Nk7wUOAh+lq3K1LrXs=";
```
