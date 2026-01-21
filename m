From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenmonitor: change upstream to fix gcc15 compilation
Date: Wed, 21 Jan 2026 16:29:50 +0000
Message-ID: <476852.rc2713366068@nixpkgs.nixlore.dev>
In-Reply-To: <476852.patch.8a7194aaaa96@nixpkgs.nixlore.dev>
References: <476852@nixpkgs.nixlore.dev> <476852.patch.8a7194aaaa96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476852#discussion_r2713366068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zenmonitor/package.nix b/pkgs/by-name/ze/zenmonitor/package.nix
> @@ -11,11 +11,11 @@ stdenv.mkDerivation rec {
> [...]
>      repo = "zenmonitor3";
> -    rev = "a09f0b25d33967fd32f3831304be049b008cdabf";
> -    sha256 = "sha256-5N1Hhv2s0cv4Rujw4wFGHyIy7NyKAFThVvAo+xXqSyk=";
> +    rev = "1e1ceec7353dc418578fe8ae56536bfee6adeca3";
> +    sha256 = "sha256-q5BeLu0A2XJkJL8ptN4hj/iLhQmpb16QEhOuIhNzVaI=";
>    };
>  
>    buildInputs = [ gtk3 ];

please write out meta.homepage
