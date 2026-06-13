From: "Fijxu" <Fijxu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal_1_20: init at 1.20.3
Date: Sat, 13 Jun 2026 14:35:33 +0000
Message-ID: <512881.rc3408099863@nixpkgs.nixlore.dev>
In-Reply-To: <512881.rc3407906171@nixpkgs.nixlore.dev>
References: <512881@nixpkgs.nixlore.dev> <512881.rc3407906171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512881#discussion_r3408099863
X-GitHub-Login: Fijxu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -342,5 +342,13 @@ rec {
>      doCheck = false;
>    };
>  
> -  crystal = crystal_1_19;
> +  crystal_1_20 = generic {
> +    version = "1.20.1";
> +    sha256 = "sha256-pPYM/+nx7ObDmnvV1zbYMUc4qSSj7BYQA3bXH4ccJfw=";

@straight-shoota done, ty!
