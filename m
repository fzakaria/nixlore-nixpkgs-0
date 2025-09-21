From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mieru: 3.19.1 -> 3.19.2
Date: Sun, 21 Sep 2025 09:09:55 +0000
Message-ID: <441759.rc2366137593@nixpkgs.nixlore.dev>
In-Reply-To: <441759.rc2366133779@nixpkgs.nixlore.dev>
References: <441759@nixpkgs.nixlore.dev> <441759.rc2366133779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441759#discussion_r2366137593
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mieru/package.nix b/pkgs/by-name/mi/mieru/package.nix
> @@ -1,18 +1,19 @@
> [...]
>    buildGoModule,
>    fetchFromGitHub,
>  }:
>  
>  buildGoModule rec {
>    pname = "mieru";
> -  version = "3.19.1";
> +  version = "3.19.2";

It seems to be building fine in sandbox with `doCheck = !stdenv.hostPlatform.isDarwin;` so might as well bump to latest. Please check functionality too if possible, I'm not behind GFW so cannot fully test.
