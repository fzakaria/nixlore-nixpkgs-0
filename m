From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.mypyllant: init at 0.9.9
Date: Sat, 06 Dec 2025 19:13:23 +0000
Message-ID: <467747.rc2595311897@nixpkgs.nixlore.dev>
In-Reply-To: <467747.patch.c1672895058a@nixpkgs.nixlore.dev>
References: <467747@nixpkgs.nixlore.dev> <467747.patch.c1672895058a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467747#discussion_r2595311897
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/country-list/default.nix b/pkgs/development/python-modules/country-list/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  build-system = [
> +    poetry-core
> +  ];
> +
> +  meta = with lib; {
> +    description = "List of all countries with names and ISO 3166-1 codes in all languages.";

```suggestion
    description = "List of all countries with names and ISO 3166-1 codes in all languages";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
