From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Mon, 04 Aug 2025 07:42:34 +0000
Message-ID: <430180.rc2250675474@nixpkgs.nixlore.dev>
In-Reply-To: <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2250675474
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatito/package.nix b/pkgs/by-name/fl/flatito/package.nix
> @@ -34,7 +34,7 @@ buildRubyGem rec {
>    passthru.updateScript = bundlerUpdateScript "${pname}";
>  
>    meta = with lib; {
> -    description = "It allows you to search for a key and get the value and the line number where it is located in YAML and JSON files";
> +    description = "Grep for YAML and JSON files";

```suggestion
    description = "Grep in YAML and JSON files";
```

or

```suggestion
    description = "Grep for keys in YAML and JSON files";
```

I think I like the second one better.
