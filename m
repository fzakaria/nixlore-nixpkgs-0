From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: extract shared builder, init at 1.92.144
Date: Thu, 23 Jul 2026 15:00:48 +0000
Message-ID: <540488.rc3639140219@nixpkgs.nixlore.dev>
In-Reply-To: <540488.patch.a16f93f8dad4@nixpkgs.nixlore.dev>
References: <540488@nixpkgs.nixlore.dev> <540488.patch.a16f93f8dad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540488#discussion_r3639140219
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8466,6 +8466,9 @@ with pkgs;
>  
>    bitwig-studio = bitwig-studio6;
>  
> +  brave = (callPackage ../applications/networking/browsers/brave { }).brave;

Why not move the packages to by-name?
