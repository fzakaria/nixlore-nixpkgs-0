From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copyparty: init at 1.19.20
Date: Sat, 01 Nov 2025 06:32:05 +0000
Message-ID: <457402.rc2483154498@nixpkgs.nixlore.dev>
In-Reply-To: <457402.r3406901416@nixpkgs.nixlore.dev>
References: <457402@nixpkgs.nixlore.dev> <457402.r3406901416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457402#discussion_r2483154498
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10807,6 +10807,44 @@ with pkgs;
>  
>    confclerk = libsForQt5.callPackage ../applications/misc/confclerk { };
>  
> +  copyparty-min = copyparty.override {

instead of all of this, put in into files under `pkgs/by-name`. `all-packages.nix` is preferred to not be populated anew
