From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] barman: 3.19.1 -> 3.20.1; barman: fix build failure on darwin
Date: Wed, 04 Nov 2026 19:40:36 +0000
Message-ID: <564426.rc4472421204@nixpkgs.nixlore.dev>
In-Reply-To: <564426.rc4471039872@nixpkgs.nixlore.dev>
References: <564426@nixpkgs.nixlore.dev> <564426.rc4471039872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564426#discussion_r4472421204
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/barman/package.nix b/pkgs/by-name/ba/barman/package.nix
> @@ -51,24 +50,21 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      python-snappy
>    ];
>  
> +  nativeInstallCheckInputs = [ versionCheckHook ];

thanks, fixed
