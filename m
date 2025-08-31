From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-recursive-crawl: init at 0.2.3
Date: Sun, 31 Aug 2025 21:24:00 +0000
Message-ID: <439005.rc2312635207@nixpkgs.nixlore.dev>
In-Reply-To: <439005.patch.1236f2ad0b80@nixpkgs.nixlore.dev>
References: <439005@nixpkgs.nixlore.dev> <439005.patch.1236f2ad0b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439005#discussion_r2312635207
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-recursive-crawl/default.nix b/pkgs/development/python-modules/colcon-recursive-crawl/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    # We use pytest-cov-stub instead (and it is not a runtime dependency anyways)
> +    "pytest-cov"
> +  ];
> +
> +  meta = {
> +    description = "Extension for colcon to recursively crawl for packages";
> +    homepage = "http://colcon.readthedocs.io/";
> +    downloadPage = "https://github.com/colcon/colcon-recursive-crawl";

```suggestion
    homepage = "https://colcon.readthedocs.io/";
    downloadPage = "https://github.com/colcon/colcon-recursive-crawl";
```
