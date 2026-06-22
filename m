From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pingouin: init at 0.6.1
Date: Mon, 22 Jun 2026 12:24:10 +0000
Message-ID: <528779.rc3452148167@nixpkgs.nixlore.dev>
In-Reply-To: <528779.patch.c67d9af39c06@nixpkgs.nixlore.dev>
References: <528779@nixpkgs.nixlore.dev> <528779.patch.c67d9af39c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528779#discussion_r3452148167
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pingouin/default.nix b/pkgs/development/python-modules/pingouin/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    extras = [
> +      mpmath
> +    ];
> +  };
> +
> +  pythonImportsCheck = [
> +    "pingouin"
> +  ];

Same here, but here there are more pytest tests so it seems.
