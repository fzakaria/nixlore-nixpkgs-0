From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.efficient-apriori: init at 2.0.6
Date: Wed, 16 Sep 2026 16:30:07 +0000
Message-ID: <563786.rc4028352123@nixpkgs.nixlore.dev>
In-Reply-To: <563786.rc4025213196@nixpkgs.nixlore.dev>
References: <563786@nixpkgs.nixlore.dev> <563786.rc4025213196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563786#discussion_r4028352123
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/efficient-apriori/default.nix b/pkgs/development/python-modules/efficient-apriori/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  pythonImportsCheck = [
> +    "efficient_apriori"
> +  ];

Oh, right. I need to brush up my knowledge about when it's needed and when it's redundant :)
