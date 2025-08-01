From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.py-tree-sitter-spthy, python3Packages.batch-tamarin: init at 1.2.1, 0.2.5
Date: Fri, 01 Aug 2025 12:24:20 +0000
Message-ID: <430083.rc2247848988@nixpkgs.nixlore.dev>
In-Reply-To: <430083.patch.d7e95c3ef24f@nixpkgs.nixlore.dev>
References: <430083@nixpkgs.nixlore.dev> <430083.patch.d7e95c3ef24f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430083#discussion_r2247848988
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/batch-tamarin/default.nix b/pkgs/development/python-modules/batch-tamarin/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  graphviz,
> +}:
> +buildPythonPackage rec {
> +  pname = "batch-tamarin";
> +  version = "0.2.5";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.9";

```suggestion
```
The matching versions of Python aren't packaged anymore
