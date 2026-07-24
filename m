From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.textdistance: migrate to pyproject
Date: Fri, 24 Jul 2026 12:46:08 +0000
Message-ID: <545169.rc3645390403@nixpkgs.nixlore.dev>
In-Reply-To: <545169.rc3645381178@nixpkgs.nixlore.dev>
References: <545169@nixpkgs.nixlore.dev> <545169.rc3645381178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545169#discussion_r3645390403
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textdistance/default.nix b/pkgs/development/python-modules/textdistance/default.nix
> @@ -2,18 +2,24 @@
> [...]
> +    inherit (finalAttrs) version;
>      hash = "sha256-1tq8ULTqgyzc8OHmAhvQx/zZreFViI15u2o8Mfzi3G8=";
>    };
>  
> +  build-system = [ setuptools ];
> +
>    # There aren't tests
>    doCheck = false;

Yep, gimme a sec
