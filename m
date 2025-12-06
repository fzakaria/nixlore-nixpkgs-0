From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.mypyllant: init at 0.9.9
Date: Sat, 06 Dec 2025 19:15:21 +0000
Message-ID: <467747.rc2595313179@nixpkgs.nixlore.dev>
In-Reply-To: <467747.patch.75c24d4ef07d@nixpkgs.nixlore.dev>
References: <467747@nixpkgs.nixlore.dev> <467747.patch.75c24d4ef07d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467747#discussion_r2595313179
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypyllant/default.nix b/pkgs/development/python-modules/mypyllant/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  dependencies = [
> +    aiohttp
> +    pydantic
> +  ];
> +
> +  meta = with lib; {
> +    description = "A Python library to interact with the API behind the myVAILLANT app";

```suggestion
    description = "Python library to interact with the API behind the myVAILLANT app";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
