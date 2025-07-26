From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flang: init at 20.x
Date: Sat, 26 Jul 2025 10:44:24 +0000
Message-ID: <428306.rc2232840728@nixpkgs.nixlore.dev>
In-Reply-To: <428306.patch.0075e5fa7952@nixpkgs.nixlore.dev>
References: <428306@nixpkgs.nixlore.dev> <428306.patch.0075e5fa7952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428306#discussion_r2232840728
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2948,6 +2948,7 @@ with pkgs;
>    fcitx5-table-other = callPackage ../tools/inputmethods/fcitx5/fcitx5-table-other.nix { };
>  
>    flannel = callPackage ../tools/networking/flannel { };
> +

This looks stray.
