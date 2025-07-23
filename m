From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.supervision: init at 0.26.1
Date: Wed, 23 Jul 2025 19:32:02 +0000
Message-ID: <427782.rc2226464238@nixpkgs.nixlore.dev>
In-Reply-To: <427782.patch.5d210c25aa07@nixpkgs.nixlore.dev>
References: <427782@nixpkgs.nixlore.dev> <427782.patch.5d210c25aa07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427782#discussion_r2226464238
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supervision/default.nix b/pkgs/development/python-modules/supervision/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +      pandas
> +    ];
> +  };
> +
> +  pythonImportsCheck = [
> +    "supervision"
> +  ];
> +

add pytestCheckHook
