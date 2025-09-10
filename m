From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mkdocs-macros-plugin: 1.0.5 -> 1.3.9
Date: Wed, 10 Sep 2025 22:09:27 +0000
Message-ID: <439723.rc2338024812@nixpkgs.nixlore.dev>
In-Reply-To: <439723.rc2335567576@nixpkgs.nixlore.dev>
References: <439723@nixpkgs.nixlore.dev> <439723.rc2335567576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439723#discussion_r2338024812
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-macros-plugin/default.nix b/pkgs/development/python-modules/mkdocs-macros-plugin/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    pytestCheckHook
> +    mkdocs-test
> +  ];
> +
> +  disabledTests = [
> +    # was not able to get them running
> +    "test_pages"
> +    "test_strict"

Thanks, I managed to get all tests working except: `test_pages`. The verbose thing helped a lot.

I've verified that this test works in docker with a venv. I will look into that in the next week or so.
