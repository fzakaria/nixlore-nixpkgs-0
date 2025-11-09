From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lexy: init at 0.5.1
Date: Sun, 09 Nov 2025 16:05:27 +0000
Message-ID: <458137.rc2508142914@nixpkgs.nixlore.dev>
In-Reply-To: <458137.rc2508137492@nixpkgs.nixlore.dev>
References: <458137@nixpkgs.nixlore.dev> <458137.rc2508137492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458137#discussion_r2508142914
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lexy/package.nix b/pkgs/by-name/le/lexy/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +      mkdocs-material
> +    ];
> +  };
> +
> +  pythonImportsCheck = [
> +    "lexy"
> +  ];
> +

`versionCheckHook` runs a test to check the output of `lexy --version` contains the `version` value.
