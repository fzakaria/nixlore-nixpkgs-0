From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glaze: add a few missing build-time options
Date: Mon, 24 Nov 2025 13:50:36 +0000
Message-ID: <446397.rc2556367524@nixpkgs.nixlore.dev>
In-Reply-To: <446397.patch.70a87b6c7251@nixpkgs.nixlore.dev>
References: <446397@nixpkgs.nixlore.dev> <446397.patch.70a87b6c7251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446397#discussion_r2556367524
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glaze/package.nix b/pkgs/by-name/gl/glaze/package.nix
> @@ -3,7 +3,10 @@
>    stdenv,
>    fetchFromGitHub,
>    cmake,
> -  enableAvx2 ? false,
> +  openssl,
> +  enableSIMD ? false,

Default should be true??

https://github.com/stephenberry/glaze/blob/main/CMakeLists.txt#L58
