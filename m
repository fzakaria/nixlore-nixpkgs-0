From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vowpal-wabbit: 9.11.2 -> 9.11.9, fix build, modernise
Date: Mon, 09 Nov 2026 11:06:02 +0000
Message-ID: <554024.rc4512030637@nixpkgs.nixlore.dev>
In-Reply-To: <554024.patch.6c8029286654@nixpkgs.nixlore.dev>
References: <554024@nixpkgs.nixlore.dev> <554024.patch.6c8029286654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554024#discussion_r4512030637
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vowpal-wabbit/package.nix b/pkgs/by-name/vo/vowpal-wabbit/package.nix
> @@ -14,33 +15,33 @@
> [...]
> -    hash = "sha256-A1Eqj843QidqVlADi6qEKFuw+T0h1FxkRwJ9oRTZgeU=";
> +    hash = "sha256-4TvvTV51d4PjvRXOXFyJOpRJlPwulL+qIz62oig9P9g=";
>      fetchSubmodules = true;
>    };
>  
> -  patches = [
> -    # https://github.com/VowpalWabbit/vowpal_wabbit/pull/4916
> -    ./add-missing-includes.patch

Could you delete the patch file too, now that's unused?

In the same commit as you deleted this line :)
