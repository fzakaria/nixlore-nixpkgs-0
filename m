From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.argostranslate: modernize, update, and enable tests
Date: Tue, 17 Feb 2026 19:33:34 +0000
Message-ID: <491472.rc2818725072@nixpkgs.nixlore.dev>
In-Reply-To: <491472.patch.de5dec98665a@nixpkgs.nixlore.dev>
References: <491472@nixpkgs.nixlore.dev> <491472.patch.de5dec98665a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491472#discussion_r2818725072
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/argostranslate/default.nix b/pkgs/development/python-modules/argostranslate/default.nix
> @@ -18,17 +22,18 @@ let
> [...]
> -    inherit pname version;
> +    inherit (finalAttrs) pname version;
>      hash = "sha256-3YzBMnqmcTIpn5UOFg3SDTFLjPSE9UDw0i8fB8LYh2s=";
>    };
>  
> +  build-system = [ setuptools ];
> +
>    propagatedBuildInputs = [

```suggestion
  dependencies = [
```
