From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-gradient: init at 0.1.22
Date: Sun, 12 Oct 2025 07:12:16 +0000
Message-ID: <450062.rc2423374861@nixpkgs.nixlore.dev>
In-Reply-To: <450062.patch.4e6ee38270b4@nixpkgs.nixlore.dev>
References: <450062@nixpkgs.nixlore.dev> <450062.patch.4e6ee38270b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450062#discussion_r2423374861
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-gradient/default.nix b/pkgs/development/python-modules/langchain-gradient/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    langchain-tests
> +    python-dotenv
> +    gradient
> +  ];
> +
> +  # marshmallow.exceptions.StringNotCollectionError: "only" should be a collection of strings.
> +  # Support for marshmallow > 3
> +  # pythonImportsCheck = [ "langchain_gradient" ];

If even the main module can't be imported, should we really add this package? Or maybe let's just mark it as broken.
