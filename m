From: "aljazerzen" <aljazerzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zensical: 0.0.31 -> 0.0.39
Date: Sat, 02 May 2026 17:08:39 +0000
Message-ID: <515780.rc3176949798@nixpkgs.nixlore.dev>
In-Reply-To: <515780.rc3176690328@nixpkgs.nixlore.dev>
References: <515780@nixpkgs.nixlore.dev> <515780.rc3176690328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515780#discussion_r3176949798
X-GitHub-Login: aljazerzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zensical/package.nix b/pkgs/by-name/ze/zensical/package.nix
> @@ -8,27 +8,34 @@
> [...]
>  
> +  propagatedBuildInputs = (
> +    with python3Packages;
> +    [
> +      tomli
> +    ]
> +  );
> +

Ah, ok, then it should be added to `dependencies`, not `propagateBuildInputs`.
