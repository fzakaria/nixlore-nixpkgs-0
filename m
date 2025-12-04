From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.gnocchiclient: init at 7.2.0
Date: Thu, 04 Dec 2025 00:11:19 +0000
Message-ID: <466847.rc2586989930@nixpkgs.nixlore.dev>
In-Reply-To: <466847.patch.d542a8b0e4ba@nixpkgs.nixlore.dev>
References: <466847@nixpkgs.nixlore.dev> <466847.patch.d542a8b0e4ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466847#discussion_r2586989930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-gnocchiclient/default.nix b/pkgs/development/python-modules/python-gnocchiclient/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [
> +    flake8
> +    python-openstackclient
> +    pytest
> +    pytest-xdist
> +    pytest

```suggestion
    pytestCheckHook
    pytest-xdist
```
