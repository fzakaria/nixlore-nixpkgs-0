From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.willow: 1.11.0 -> 1.12.0
Date: Mon, 27 Oct 2025 22:22:49 +0000
Message-ID: <456216.rc2467236084@nixpkgs.nixlore.dev>
In-Reply-To: <456216.rc2467153780@nixpkgs.nixlore.dev>
References: <456216@nixpkgs.nixlore.dev> <456216.rc2467153780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456216#discussion_r2467236084
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/willow/default.nix b/pkgs/development/python-modules/willow/default.nix
> @@ -16,7 +16,7 @@
>  
>  buildPythonPackage rec {
>    pname = "willow";
> -  version = "1.11.0";
> +  version = "1.12.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

I will have to create a new PR to fix this
