From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.textdistance: migrate to pyproject
Date: Fri, 24 Jul 2026 12:44:18 +0000
Message-ID: <545169.rc3645381178@nixpkgs.nixlore.dev>
In-Reply-To: <545169.patch.1d23401a4c3b@nixpkgs.nixlore.dev>
References: <545169@nixpkgs.nixlore.dev> <545169.patch.1d23401a4c3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545169#discussion_r3645381178
X-GitHub-Login: Sigmanificient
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

Ahah, it's in my list of package to check for tests! Can you check it?
