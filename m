From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.torchao, python3Packages.torchtune: disable tests that fail on darwin, adopt
Date: Thu, 25 Dec 2025 13:49:51 +0000
Message-ID: <471546.rc2647052267@nixpkgs.nixlore.dev>
In-Reply-To: <471546.rc2645226834@nixpkgs.nixlore.dev>
References: <471546@nixpkgs.nixlore.dev> <471546.rc2645226834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471546#discussion_r2647052267
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchtune/default.nix b/pkgs/development/python-modules/torchtune/default.nix
> @@ -85,6 +85,8 @@ buildPythonPackage rec {
>      writableTmpDirAsHomeHook
>    ];
>  
> +  enabledTestPaths = [ "tests/torchtune" ];

Thanks!
