From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.jax: 0.11.0 -> 0.11.1
Date: Thu, 20 Aug 2026 21:54:44 +0000
Message-ID: <553714.rc3825658591@nixpkgs.nixlore.dev>
In-Reply-To: <553714.rc3825492692@nixpkgs.nixlore.dev>
References: <553714@nixpkgs.nixlore.dev> <553714.rc3825492692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553714#discussion_r3825658591
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jmp/default.nix b/pkgs/development/python-modules/jmp/default.nix
> @@ -1,31 +1,48 @@
> [...]
> +    jax
> +  ];
>  
>    pythonImportsCheck = [ "jmp" ];
>  
>    nativeCheckInputs = [
> -    jaxlib
> +    # jaxlib

Thanks, removed.
