From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.gnocchiclient: init at 7.2.0
Date: Thu, 04 Dec 2025 00:11:30 +0000
Message-ID: <466847.rc2586990188@nixpkgs.nixlore.dev>
In-Reply-To: <466847.patch.a4ecee6c62c4@nixpkgs.nixlore.dev>
References: <466847@nixpkgs.nixlore.dev> <466847.patch.a4ecee6c62c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466847#discussion_r2586990188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/futurist/default.nix b/pkgs/development/python-modules/futurist/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    testscenarios
> +    testtools
> +    prettytable
> +  ];
> +
> +  meta = {
> +    homepage = "https://opendev.org/openstack/futurist";
> +    description = "A collection of async functionality and additions from the future";

```suggestion
    description = "Collection of async functionality and additions from the future";
```
