From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.beetcamp: init at 0.22.0
Date: Fri, 22 Aug 2025 04:08:11 +0000
Message-ID: <428185.rc2292640592@nixpkgs.nixlore.dev>
In-Reply-To: <428185.rc2263750404@nixpkgs.nixlore.dev>
References: <428185@nixpkgs.nixlore.dev> <428185.rc2263750404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428185#discussion_r2292640592
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coloraide/default.nix b/pkgs/development/python-modules/coloraide/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "coloraide"
> +  ];
> +
> +  meta = {
> +    description = "A color library for Python";

Well the haskell packages set is generated automatically, it would be time-consuming and unreasonable to edit every description by hand. Since python packages are manually generated, it is much easier to update these to fit our conventions.
