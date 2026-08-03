From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyimpfuzzy: migrate to pyproject
Date: Mon, 03 Aug 2026 23:26:32 +0000
Message-ID: <548948.rc3708360749@nixpkgs.nixlore.dev>
In-Reply-To: <548948.patch.1e42fc90ed67@nixpkgs.nixlore.dev>
References: <548948@nixpkgs.nixlore.dev> <548948.patch.1e42fc90ed67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548948#discussion_r3708360749
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyimpfuzzy/default.nix b/pkgs/development/python-modules/pyimpfuzzy/default.nix
> @@ -4,30 +4,36 @@
> [...]
>    # no tests
>    doCheck = false;
>  
>    pythonImportsCheck = [ "pyimpfuzzy" ];
>  
>    meta = {
> -    description = "Python module which calculates and compares the impfuzzy (import fuzzy hashing)";
> +    description = "Pythpyimpfuzzyon module which calculates and compares the impfuzzy (import fuzzy hashing)";

Huh?
