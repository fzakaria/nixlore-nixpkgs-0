From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifstate: add docs
Date: Mon, 15 Sep 2025 21:03:44 +0000
Message-ID: <442958.rc2350128759@nixpkgs.nixlore.dev>
In-Reply-To: <442958.patch.0b7f8d45c684@nixpkgs.nixlore.dev>
References: <442958@nixpkgs.nixlore.dev> <442958.patch.0b7f8d45c684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442958#discussion_r2350128759
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/if/ifstate/package.nix b/pkgs/by-name/if/ifstate/package.nix
> @@ -73,6 +107,16 @@ let
>        jsonschema = "${self}/${python3Packages.python.sitePackages}/libifstate/schema/2/ifstate.conf.schema.json";
>      };
>  
> +    outputs = [
> +      "out"
> +      "doc"

How about using passthru instead of an output. That way patching ifstate does not require to build the docs.
