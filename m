From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruri: 3.8 -> 3.9.1
Date: Sat, 16 Aug 2025 16:08:19 +0000
Message-ID: <433118.rc2280490044@nixpkgs.nixlore.dev>
In-Reply-To: <433118.rc2280487414@nixpkgs.nixlore.dev>
References: <433118@nixpkgs.nixlore.dev> <433118.rc2280487414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433118#discussion_r2280490044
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

Yes.
