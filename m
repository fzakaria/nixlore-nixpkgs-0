From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.google-cloud-storage: 3.2.0 -> 3.3.0
Date: Wed, 20 Aug 2025 18:04:06 +0000
Message-ID: <434265.rc2288917920@nixpkgs.nixlore.dev>
In-Reply-To: <434265.rc2288905138@nixpkgs.nixlore.dev>
References: <434265@nixpkgs.nixlore.dev> <434265.rc2288905138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434265#discussion_r2288917920
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-cloud-storage/default.nix b/pkgs/development/python-modules/google-cloud-storage/default.nix
> @@ -72,6 +76,7 @@ buildPythonPackage rec {
>    ];
>  
>    disabledTestPaths = [
> +    "samples/"

Nice catch. Removed.
