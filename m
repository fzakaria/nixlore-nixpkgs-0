From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mkdocs-macros-plugin: 1.0.5 -> 1.3.9
Date: Thu, 11 Sep 2025 10:13:08 +0000
Message-ID: <439723.rc2339965409@nixpkgs.nixlore.dev>
In-Reply-To: <439723.rc2338348300@nixpkgs.nixlore.dev>
References: <439723@nixpkgs.nixlore.dev> <439723.rc2338348300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439723#discussion_r2339965409
X-GitHub-Login: MarcelCoding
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

Wow, I did not manage to get any info from the assertion error where the find text on the page was failing.

Thank you very much for the fix.

I find it surprising that the tests worked in a docker container evur maybe I did something wrong.
