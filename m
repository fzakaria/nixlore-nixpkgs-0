From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deluge: use standard-pkg-resources
Date: Thu, 30 Jul 2026 22:13:06 +0000
Message-ID: <546761.rc3686601852@nixpkgs.nixlore.dev>
In-Reply-To: <546761.patch.e809914026b3@nixpkgs.nixlore.dev>
References: <546761@nixpkgs.nixlore.dev> <546761.patch.e809914026b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546761#discussion_r3686601852
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/standard-pkg-resources/default.nix b/pkgs/development/python-modules/standard-pkg-resources/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    "test_get_cache_path"
> +    "test_resource_filename_rewrites_on_change"
> +    "test_version_resolved_from_egg_info"
> +    "test_interop_pkg_resources_iter_entry_points"
> +  ];
> +
> +  pythonImportsCheck = [ "pkg_resources" ];
> +  meta = {

```suggestion
  pythonImportsCheck = [ "pkg_resources" ];

  meta = {
```
