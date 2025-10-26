From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.dedupe: init at 3.0.3
Date: Sun, 26 Oct 2025 23:17:51 +0000
Message-ID: <453792.rc2464159771@nixpkgs.nixlore.dev>
In-Reply-To: <453792.rc2463164138@nixpkgs.nixlore.dev>
References: <453792@nixpkgs.nixlore.dev> <453792.rc2463164138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453792#discussion_r2464159771
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3532,6 +3536,14 @@ self: super: with self; {
>  
>    decorator = callPackage ../development/python-modules/decorator { };
>  
> +  dedupe = callPackage ../development/python-modules/dedupe { };
> +
> +  dedupe-levenshtein-search = callPackage ../development/python-modules/dedupe-levenshtein-search { };
> +
> +  dedupe-pyhacrf = callPackage ../development/python-modules/dedupe-pyhacrf { };

Done
