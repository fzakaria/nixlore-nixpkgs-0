From: "kdeldycke" <kdeldycke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cloup: 3.1.0 -> 4.0.0
Date: Thu, 26 Nov 2026 06:13:38 +0000
Message-ID: <592082.rc4704539253@nixpkgs.nixlore.dev>
In-Reply-To: <592082.rc4702696060@nixpkgs.nixlore.dev>
References: <592082@nixpkgs.nixlore.dev> <592082.rc4702696060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592082#discussion_r4704539253
X-GitHub-Login: kdeldycke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cloup/default.nix b/pkgs/development/python-modules/cloup/default.nix
> @@ -2,31 +2,37 @@
> [...]
>  
>  buildPythonPackage (finalAttrs: {
>    pname = "cloup";
> -  version = "3.1.0";
> +  version = "4.0.0";
>    pyproject = true;
>  
>    src = fetchPypi {

Thanks for the review. Just made that change! :)
