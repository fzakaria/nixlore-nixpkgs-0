From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruri: 3.8 -> 3.9.1
Date: Sat, 16 Aug 2025 15:57:26 +0000
Message-ID: <433118.rc2280487414@nixpkgs.nixlore.dev>
In-Reply-To: <433118.patch.ea46305f38ec@nixpkgs.nixlore.dev>
References: <433118@nixpkgs.nixlore.dev> <433118.patch.ea46305f38ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433118#discussion_r2280487414
X-GitHub-Login: Prince213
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

Is this necessary?
