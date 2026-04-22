From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr: 3.3.5 -> 3.4.7
Date: Wed, 22 Apr 2026 20:07:13 +0000
Message-ID: <502834.rc3126617089@nixpkgs.nixlore.dev>
In-Reply-To: <502834.patch.f4379328aa52@nixpkgs.nixlore.dev>
References: <502834@nixpkgs.nixlore.dev> <502834.patch.f4379328aa52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502834#discussion_r3126617089
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openexr/3.nix b/pkgs/development/libraries/openexr/3.nix
> @@ -13,13 +13,13 @@
> [...]
> +  version = "3.4.7";
>  
>    src = fetchFromGitHub {
>      owner = "AcademySoftwareFoundation";
>      repo = "openexr";
>      rev = "v${version}";
> -    hash = "sha256-bJJdfr+OybCl8L27m1uRynGaU1V8D70bSzQjkDuqMDU=";
> +    hash = "sha256-cmFqvdIvD/kgKgaXLlJb17cijnBOZLZ+5qrc/mIHEaM=";

```suggestion
    hash = "sha256-jXio+PvagKTR8NjcYIQ/j8LOMNc/0sQBuaixKk/0V3k=";
```
