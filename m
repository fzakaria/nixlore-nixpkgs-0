From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_{24,25}: Fully bootstrap from source on supported platforms
Date: Thu, 21 Aug 2025 13:15:26 +0000
Message-ID: <435345.rc2291032462@nixpkgs.nixlore.dev>
In-Reply-To: <435345.rc2290528913@nixpkgs.nixlore.dev>
References: <435345@nixpkgs.nixlore.dev> <435345.rc2290528913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435345#discussion_r2291032462
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
> @@ -0,0 +1,192 @@
> [...]
> +  buildPackages,
> +  pkgsBuildTarget,
> +  targetPackages,
> +  testers,
> +  skopeo,
> +  buildGoModule,
> +  bootstrap,
> +  isGccBootstrap ? false,

ooh, didn't know about that. yes, that means I can remove the variable. Thanks!
