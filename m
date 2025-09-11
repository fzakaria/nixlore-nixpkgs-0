From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mkdocs-macros-plugin: 1.0.5 -> 1.3.9
Date: Thu, 11 Sep 2025 02:34:02 +0000
Message-ID: <439723.rc2338354512@nixpkgs.nixlore.dev>
In-Reply-To: <439723.rc2338348300@nixpkgs.nixlore.dev>
References: <439723@nixpkgs.nixlore.dev> <439723.rc2338348300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439723#discussion_r2338354512
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-macros-plugin/default.nix b/pkgs/development/python-modules/mkdocs-macros-plugin/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  disabledTestPaths = [
> +    # we do not have brew and mkdocs-d2-plugin is also not packaged in nixpkgs,
> +    "test/plugin_d2/test_t2.py"
> +  ];
> +
> +  disabledTests = [
> +    # was not able to get them running
> +    "test_pages"

Actually, I just opened a PR: https://github.com/fralau/super-collections/pull/8
You can use `fetchpatch` until it is merged.
