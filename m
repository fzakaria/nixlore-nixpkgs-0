From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.osrf-pycommon: init at 2.1.7
Date: Wed, 13 Aug 2025 12:43:16 +0000
Message-ID: <432464.rc2273343604@nixpkgs.nixlore.dev>
In-Reply-To: <432464.rc2273068015@nixpkgs.nixlore.dev>
References: <432464@nixpkgs.nixlore.dev> <432464.rc2273068015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432464#discussion_r2273343604
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osrf-pycommon/default.nix b/pkgs/development/python-modules/osrf-pycommon/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "osrf_pycommon" ];
> +
> +  meta = {
> +    description = "Commonly needed Python modules used by Python software developed at OSRF";
> +    homepage = "http://osrf-pycommon.readthedocs.org/";

done
