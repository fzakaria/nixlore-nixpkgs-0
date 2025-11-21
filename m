From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 4.5.4 -> 5.0.0
Date: Fri, 21 Nov 2025 16:32:11 +0000
Message-ID: <463011.rc2550335853@nixpkgs.nixlore.dev>
In-Reply-To: <463011.patch.cc5ead2c503d@nixpkgs.nixlore.dev>
References: <463011@nixpkgs.nixlore.dev> <463011.patch.cc5ead2c503d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463011#discussion_r2550335853
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -116,14 +117,18 @@ in
> [...]
>      name = "source";
>      url = "https://download.blender.org/source/blender-${finalAttrs.version}.tar.xz";
> -    hash = "sha256-/cYMCWgojkO1mqzJ4BZwbwXPuBmg66T+gzpEuLiOskY=";
> +    hash = "sha256-UUHsylDmMWRcr1gGiXuYnno7D6uMjLqTYd9ak4FnZis=";
>    };
>  
> +  patches = [
> +    ./fix-hip-path.patch # https://projects.blender.org/blender/blender/pulls/150321

Any chance to fetchpatch2 `https://projects.blender.org/blender/blender/pulls/150321.diff`?
