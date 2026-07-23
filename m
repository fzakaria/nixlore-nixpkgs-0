From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libr3: migrate to pcre2 and modernize
Date: Thu, 23 Jul 2026 12:45:03 +0000
Message-ID: <526145.rc3638161188@nixpkgs.nixlore.dev>
In-Reply-To: <526145.rc3638137176@nixpkgs.nixlore.dev>
References: <526145@nixpkgs.nixlore.dev> <526145.rc3638137176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526145#discussion_r3638161188
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libr3/package.nix b/pkgs/by-name/li/libr3/package.nix
> @@ -2,37 +2,45 @@
> [...]
>      pkg-config
>    ];
>  
> -  buildInputs = [ check ];
> -  propagatedBuildInputs = [ pcre ];
> +  buildInputs = [
> +    check
> +    pcre2

(probably should get a comment explaining why)
