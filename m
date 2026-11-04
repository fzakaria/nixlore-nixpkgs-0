From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] barman: 3.19.1 -> 3.20.1; barman: fix build failure on darwin
Date: Wed, 04 Nov 2026 19:47:00 +0000
Message-ID: <564426.rc4472489079@nixpkgs.nixlore.dev>
In-Reply-To: <564426.patch.e9f940440aae@nixpkgs.nixlore.dev>
References: <564426@nixpkgs.nixlore.dev> <564426.patch.e9f940440aae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564426#discussion_r4472489079
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/barman/package.nix b/pkgs/by-name/ba/barman/package.nix
> @@ -51,6 +50,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      python-snappy
>    ];
>  
> +  doInstallCheck = true;
> +

Can be removed too.
