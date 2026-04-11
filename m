From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-desktop: 3.4.13 -> 3.5.7, package from source, add dtomvan as a maintainer
Date: Sat, 11 Apr 2026 17:27:25 +0000
Message-ID: <428742.rc3068335857@nixpkgs.nixlore.dev>
In-Reply-To: <428742.rc3066646621@nixpkgs.nixlore.dev>
References: <428742@nixpkgs.nixlore.dev> <428742.rc3066646621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428742#discussion_r3068335857
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-desktop/package.nix b/pkgs/by-name/gi/github-desktop/package.nix
> @@ -1,108 +1,200 @@
> [...]
> +    hash = "sha256-fUroSrRH9PmvWFZwu+HuGX6zpZHVCZpgWTSuO2WG/Xg=";
> +    leaveDotGit = true;
> +    fetchSubmodules = true;
> +    postFetch = ''
> +      cd $out
> +      git rev-parse HEAD > .gitrev
> +      rm -rf .git
> +    '';

Whoa cool new fetchgit feature! Thanks!
