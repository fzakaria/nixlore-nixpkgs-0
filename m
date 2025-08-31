From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages: init mkdocs-table-reader-plugin at 3.1.0
Date: Sun, 31 Aug 2025 23:16:03 +0000
Message-ID: <439002.rc2312668574@nixpkgs.nixlore.dev>
In-Reply-To: <439002.patch.0226752420f0@nixpkgs.nixlore.dev>
References: <439002@nixpkgs.nixlore.dev> <439002.patch.0226752420f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439002#discussion_r2312668574
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-table-reader-plugin/default.nix b/pkgs/development/python-modules/mkdocs-table-reader-plugin/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "mkdocs_table_reader_plugin"
> +  ];
> +
> +  disabledTests = [
> +    "test_compatibility_markdownextradata"
> +    "test_macros_jinja2_syntax"

Would be nice to have a very short comment on why the tests are disabled.
