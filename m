From: "dabao1955" <dabao1955@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruri: 3.8 -> 3.9.1
Date: Sat, 16 Aug 2025 16:11:19 +0000
Message-ID: <433118.rc2280491156@nixpkgs.nixlore.dev>
In-Reply-To: <433118.rc2280487414@nixpkgs.nixlore.dev>
References: <433118@nixpkgs.nixlore.dev> <433118.rc2280487414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433118#discussion_r2280491156
X-GitHub-Login: dabao1955
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruri/package.nix b/pkgs/by-name/ru/ruri/package.nix
> @@ -4,28 +4,33 @@
> [...]
>  
>    buildInputs = [
>      libcap
>      libseccomp
>    ];
>  
> +  nativeBuildInputs = [ cmake ];
> +  cmakeFlags = [ ];

well I will remove it
