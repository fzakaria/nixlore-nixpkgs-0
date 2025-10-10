From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meowhttp: init at 1.0
Date: Fri, 10 Oct 2025 19:29:26 +0000
Message-ID: <450762.rc2421857553@nixpkgs.nixlore.dev>
In-Reply-To: <450762.patch.28400df3e934@nixpkgs.nixlore.dev>
References: <450762@nixpkgs.nixlore.dev> <450762.patch.28400df3e934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450762#discussion_r2421857553
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meowhttp/package.nix b/pkgs/by-name/me/meowhttp/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +  nativeBuildInputs = [
> +    clang
> +    cmake
> +    gnumake
> +    openssl
> +  ];
> +

Can we run the [tests](https://github.com/maukkis/meowHttp/tree/main/test)?
