From: "Fijxu" <Fijxu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: add crystal 1_22
Date: Tue, 17 Nov 2026 12:19:47 +0000
Message-ID: <575447.rc4599455905@nixpkgs.nixlore.dev>
In-Reply-To: <575447.rc4598976933@nixpkgs.nixlore.dev>
References: <575447@nixpkgs.nixlore.dev> <575447.rc4598976933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575447#discussion_r4599455905
X-GitHub-Login: Fijxu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -366,5 +367,13 @@ rec {
>      doCheck = false;
>    };
>  
> -  crystal = crystal_1_21;
> +  crystal_1_22 = generic {
> +    version = "1.22.3";
> +    sha256 = "sha256-UvuuJ18FZm7PGJ0mLskdrOxgRnlVDSl/QL5rQTu7Guc=";
> +    binary = binaryCrystal_1_10;

Oh right, I forgot about that! I'll update it later
