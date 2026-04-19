From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld64: 954.16 -> 956.6
Date: Sun, 19 Apr 2026 02:12:03 +0000
Message-ID: <510469.rc3106160151@nixpkgs.nixlore.dev>
In-Reply-To: <510469.rc3106156866@nixpkgs.nixlore.dev>
References: <510469@nixpkgs.nixlore.dev> <510469.rc3106156866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510469#discussion_r3106160151
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
> @@ -19,25 +19,34 @@ let
> [...]
> +    dyldinfo = fetchFromGitHub {
>        owner = "apple-oss-distributions";
>        repo = "ld64";
>        tag = "ld64-762";
>        hash = "sha256-UIq/fwO40vk8yvoTfx+UlLhnuzkI0Ih+Ym6W/BwnP0s=";
>      };
>  
> +    machochecker = fetchFromGitHub {

I pushed an update that adds a comment.
