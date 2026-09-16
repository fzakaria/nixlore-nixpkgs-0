From: "rutwik1221" <rutwik1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.efficient-apriori: init at 2.0.6
Date: Wed, 16 Sep 2026 16:12:39 +0000
Message-ID: <563786.rc4028197778@nixpkgs.nixlore.dev>
In-Reply-To: <563786.rc4025213196@nixpkgs.nixlore.dev>
References: <563786@nixpkgs.nixlore.dev> <563786.rc4025213196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563786#discussion_r4028197778
X-GitHub-Login: rutwik1221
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

Hey I've added the update script, but isn't this redundant as buildPythonPackage defaults to nix-update-script?
