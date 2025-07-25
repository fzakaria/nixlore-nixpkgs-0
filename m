From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Fri, 25 Jul 2025 23:02:32 +0000
Message-ID: <427615.rc2232153401@nixpkgs.nixlore.dev>
In-Reply-To: <427615.patch.79e7b2a73b41@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev> <427615.patch.79e7b2a73b41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#discussion_r2232153401
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10345,6 +10344,8 @@ with pkgs;
>      nodejs = nodejs_20;
>    };
>  
> +  libmaa = callPackage ../by-name/li/libmaa { };

No need, remove, the whole point of by-name is you don't have to write this line
