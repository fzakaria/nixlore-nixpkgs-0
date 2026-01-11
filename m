From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.smolagents: 1.21.3 -> 1.23.0; fix python3.14 build
Date: Sun, 11 Jan 2026 22:04:01 +0000
Message-ID: <477978.rc2680381470@nixpkgs.nixlore.dev>
In-Reply-To: <477978.rc2680364878@nixpkgs.nixlore.dev>
References: <477978@nixpkgs.nixlore.dev> <477978.rc2680364878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477978#discussion_r2680381470
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smolagents/default.nix b/pkgs/development/python-modules/smolagents/default.nix
> @@ -129,6 +138,7 @@ buildPythonPackage (finalAttrs: {
>      pytestCheckHook
>      wikipedia-api
>    ]
> +  ++ lib.optional (stdenv.hostPlatform.isDarwin) pytest-timeout

Done, though `nix fmt` formatted it all inline
