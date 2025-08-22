From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.beetcamp: init at 0.22.0
Date: Fri, 22 Aug 2025 04:05:00 +0000
Message-ID: <428185.rc2292637964@nixpkgs.nixlore.dev>
In-Reply-To: <428185.rc2263750404@nixpkgs.nixlore.dev>
References: <428185@nixpkgs.nixlore.dev> <428185.rc2263750404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428185#discussion_r2292637964
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coloraide/default.nix b/pkgs/development/python-modules/coloraide/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "coloraide"
> +  ];
> +
> +  meta = {
> +    description = "A color library for Python";

Library descriptions are often automatically generated from upstream, as this one is. The Haskell package set uses the descriptions from upstream as well:

```
$ nix eval -f . haskellPackages.Agda.meta.description
"A dependently typed functional programming language and proof assistant"
````
