From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binternet: init at 0-unstable-2026-09-28
Date: Thu, 14 May 2026 19:01:18 +0000
Message-ID: <519188.rc3243613750@nixpkgs.nixlore.dev>
In-Reply-To: <519188.patch.b5b4ef4494ed@nixpkgs.nixlore.dev>
References: <519188@nixpkgs.nixlore.dev> <519188.patch.b5b4ef4494ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519188#discussion_r3243613750
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binternet/package.nix b/pkgs/by-name/bi/binternet/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    rev = "c3a3ce76bf12b8dfabebaa14f33e46181ac199d3";
> +    hash = "sha256-+uiORW9TDW/rlalzCqzq7VW6s/xJ2KPoG8ojF7ZWPm8=";
> +  };
> +
> +  # PHP application, no build step
> +  dontBuild = true;
> +
> +  installPhase = ''

Could we move this to a pre/post install ?
