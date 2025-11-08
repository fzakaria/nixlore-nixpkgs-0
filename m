From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.redshift-connector: 2.1.8 -> 2.1.9, fixes
Date: Sat, 08 Nov 2025 20:14:20 +0000
Message-ID: <459321.rc2507106255@nixpkgs.nixlore.dev>
In-Reply-To: <459321.rc2501704793@nixpkgs.nixlore.dev>
References: <459321@nixpkgs.nixlore.dev> <459321.rc2501704793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459321#discussion_r2507106255
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/redshift-connector/default.nix b/pkgs/development/python-modules/redshift-connector/default.nix
> @@ -51,6 +61,16 @@ buildPythonPackage rec {
>    # integration tests require a Redshift cluster
>    enabledTestPaths = [ "test/unit" ];
>  
> +  disabledTests = [
> +    # AttributeError: 'itertools._tee' object has no attribute 'status_code'

Done. Thanks.
