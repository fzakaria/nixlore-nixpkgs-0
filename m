From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dishka: init at 1.10.1
Date: Tue, 01 Sep 2026 16:29:02 +0000
Message-ID: <558771.rc3906203590@nixpkgs.nixlore.dev>
In-Reply-To: <558771.patch.03c7cbf838e0@nixpkgs.nixlore.dev>
References: <558771@nixpkgs.nixlore.dev> <558771.patch.03c7cbf838e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558771#discussion_r3906203590
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dishka/default.nix b/pkgs/development/python-modules/dishka/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    "tests/integrations/base"
> +    "tests/unit"
> +  ];
> +
> +  pythonImportsCheck = [ "dishka" ];
> +
> +  meta = {
> +    description = "Cute DI framework with scopes and agreeable API";

https://dishka.readthedocs.io/en/stable/ ?
