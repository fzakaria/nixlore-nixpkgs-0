From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flang: init at 20.x
Date: Fri, 25 Jul 2025 14:34:34 +0000
Message-ID: <428306.rc2231270972@nixpkgs.nixlore.dev>
In-Reply-To: <428306.patch.0075e5fa7952@nixpkgs.nixlore.dev>
References: <428306@nixpkgs.nixlore.dev> <428306.patch.0075e5fa7952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428306#discussion_r2231270972
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2950,6 +2950,7 @@ with pkgs;
>    fcitx5-table-other = callPackage ../tools/inputmethods/fcitx5/fcitx5-table-other.nix { };
>  
>    flannel = callPackage ../tools/networking/flannel { };
> +  flang = llvmPackages.libflang;

better move it slightly upwards, right above Flannel
