From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xmlsec: cleanup, skip failing test on `x86_64-darwin`
Date: Wed, 25 Mar 2026 21:35:40 +0000
Message-ID: <503195.rc2991188374@nixpkgs.nixlore.dev>
In-Reply-To: <503195.rc2985128054@nixpkgs.nixlore.dev>
References: <503195@nixpkgs.nixlore.dev> <503195.rc2985128054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503195#discussion_r2991188374
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xmlsec/default.nix b/pkgs/development/python-modules/xmlsec/default.nix
> @@ -1,67 +1,88 @@
> [...]
> +
>    pythonImportsCheck = [ "xmlsec" ];
>  
>    meta = {
>      description = "Python bindings for the XML Security Library";
>      homepage = "https://github.com/mehcode/python-xmlsec";
> -    changelog = "https://github.com/xmlsec/python-xmlsec/releases/tag/${version}";
> +    changelog = "https://github.com/mehcode/python-xmlsec/releases/tag/${finalAttrs.src.tag}";

Somewhat it didn't when I tried yesterday. Thanks for double-checking. I updated the URLs.
